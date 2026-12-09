# VOIDEX Identity and Authorization Contract

**Status:** Proposed contract for implementation  
**Target milestone:** Identity foundation  
**Applies to:** VOIDEX shell, first-party modules, and future plugins

This document defines the trust boundary for accounts, workspaces, sessions, memberships, and capability grants. It is a contract for later server implementation, not a claim that authentication or authorization currently exists in the Flutter app.

## 1. Non-negotiable rules

1. **Deny by default.** Missing, malformed, expired, revoked, or ambiguous authorization context means deny.
2. **Server is authoritative.** A Flutter route guard, hidden button, local preference, or client-supplied role is never proof of permission.
3. **Workspace isolation.** Every tenant-owned resource and query is scoped to one workspace. Never infer workspace access from account identity alone.
4. **Least privilege.** A membership role is a coarse ceiling; sensitive actions additionally require named capability grants.
5. **Re-check at execution.** Background jobs and delayed actions re-evaluate membership, grant scope, expiry, and revocation when they execute.
6. **Keep module identities separate.** PICKEL, VEXA, and GAIA do not share memory, credentials, or tool authority by default. GAIA's seven systems inherit only explicitly delegated, narrow GAIA authority.
7. **Auditable decisions.** Record allow/deny outcomes and policy identifiers without logging secrets or private content.

## 2. Identity and tenancy records

Use opaque, immutable identifiers. Display names and email addresses are mutable profile attributes, never authorization keys.

| Record | Required fields | Invariants |
|---|---|---|
| Account | id, status, created_at | ID is immutable; disabled accounts cannot start new sessions |
| Workspace | id, owner_account_id, status | Every workspace has an active owner |
| Membership | id, workspace_id, account_id, role, status | Unique active membership per account/workspace |
| Session | id, account_id, device_id, issued_at, expires_at, revoked_at | Short-lived; revocable; never expose refresh secrets |
| CapabilityGrant | id, workspace_id, subject_type, subject_id, module_key, capability, resource_scope, granted_by, issued_at, expires_at, revoked_at | Explicit subject, scope, issuer, expiry and revocation |
| AuditEvent | id, workspace_id, actor_id, action, resource_type, resource_id, outcome, policy_version, correlation_id, created_at | Append-only to application roles; no credentials or content |

subject_type is restricted to account, module_instance, or plugin_instance. A plugin grant must identify one installed plugin instance, not merely a publisher or plugin name.

## 3. Membership roles

- **owner:** manage workspace ownership and all workspace settings; cannot bypass platform safety controls.
- **administrator:** manage members and ordinary workspace configuration; cannot transfer ownership unless separately authorized.
- **editor:** create and modify resources permitted by module policy.
- **viewer:** read only resources explicitly visible to the viewer.

Roles are not global. A role in Workspace A grants nothing in Workspace B. Module-specific capability checks still apply to sensitive operations.

## 4. Capability naming and scope

Use stable namespaced identifiers, for example:

- vault.asset.read
- vault.asset.create
- vault.asset.delete
- media.photo.import
- device.camera.capture
- device.microphone.record
- location.read
- ai.provider.invoke
- plugin.install
- automation.run
- cybersecurity.lab.execute

A grant must bind all of the following:
- workspace ID;
- subject type and ID;
- module key (and plugin installation ID when applicable);
- capability identifier;
- resource scope (specific resource IDs or an explicitly defined workspace scope);
- issuer;
- issue time and expiry;
- revocation state.

Avoid wildcard grants such as *, admin, or unrestricted filesystem/network access. If a future capability needs broader authority, define and review it as a separate capability.

## 5. Authorization decision algorithm

For every protected operation, the server must:

1. Authenticate the session and verify it is active, unexpired, and not revoked.
2. Resolve the account, requested workspace, module instance, and resource from trusted records.
3. Verify active workspace membership.
4. Verify the role permits the operation's baseline action.
5. Find an explicit grant for the exact subject, module, capability, and resource scope when the operation requires one.
6. Reject expired or revoked grants and any scope mismatch.
7. Apply module-specific policy and safety constraints.
8. Emit an audit event for the decision.
9. Execute only after an allow decision.

Any lookup failure, unavailable policy service, unknown capability, missing scope, or inconsistent record must fail closed. Do not fall back to a cached allow decision when the authorization service is unavailable.

## 6. Module and assistant isolation

- PICKEL, VEXA, and GAIA each have independent module IDs, data namespaces, conversation stores, memory policies, tool allowlists, and provider configuration.
- A shared model-provider adapter does not create shared assistant identity or shared memory.
- A handoff between assistants is a distinct audited operation with a minimal context payload. Private content requires user-visible consent.
- GAIA owns APOLLO, HEPHAESTUS, MINERVA, ARTEMIS, POSEIDON, and DEMETER. A specialist receives only the tools and data delegated for that task; it cannot enumerate or inherit the other specialists' grants.
- Plugins receive no grants on installation. Installation, enablement, and permission grant are separate user actions.

## 7. Revocation, expiry, and background work

- Revocation takes effect on the next authorization check and invalidates relevant cached decisions.
- Sessions are revoked on logout, account suspension, credential reset, or a security event.
- Grants should have the shortest practical lifetime; high-risk device and automation grants should be task-scoped or time-bounded.
- A queued job stores the requesting actor and requested scope, not a permanent authorization result.
- Before each sensitive job step, re-check current membership and grants. Stop safely if authorization has changed.

## 8. Audit and privacy

Audit only metadata needed to investigate security decisions: actor, workspace, module, capability, resource reference, outcome, policy version, correlation ID, and timestamp.

Never log passwords, access/refresh tokens, API keys, Vault plaintext, private media, or full assistant conversations in authorization logs. Restrict audit-log reads to a dedicated capability and protect the log against modification by ordinary workspace roles.

## 9. Required verification matrix

The identity implementation is not ready until automated server-side tests cover at least:

| Scenario | Expected result |
|---|---|
| No session | Deny |
| Expired or revoked session | Deny |
| Disabled account | Deny |
| No workspace membership | Deny |
| Viewer attempts a write | Deny |
| Editor accesses another workspace's resource | Deny |
| Missing capability grant | Deny |
| Grant for another module | Deny |
| Grant for another resource | Deny |
| Expired or revoked grant | Deny |
| Plugin requests undeclared capability | Deny |
| Plugin installed without grants | Deny all privileged actions |
| Job grant revoked after enqueue | Deny at execution |
| Authorization service unavailable | Deny |
| Valid scoped grant and role | Allow and audit |
| PICKEL requests VEXA private memory | Deny unless explicit handoff consent and scoped transfer exist |

Also test concurrent revocation, duplicate membership prevention, audit-event integrity, and tenant isolation at the database query layer.

## 10. Implementation sequence

1. Define typed domain records and stable capability constants.
2. Choose the identity provider and server/session architecture; document trade-offs before selecting a vendor.
3. Implement server-side authentication and workspace membership.
4. Implement a pure policy decision service with deny-by-default behavior.
5. Add database constraints and tenant-scoped repositories.
6. Add revocation propagation and background-job reauthorization.
7. Add audit events and the verification matrix.
8. Only then connect sensitive modules such as Vault, AI tools, location, camera, microphone, and automation.

## 11. Explicit non-goals

This contract does not implement login, issue tokens, grant permissions, choose a cloud provider, store credentials, or certify security. The current Flutter client must not pretend to enforce these controls locally. Production use requires a reviewed backend implementation, threat modelling, and independent security review.
