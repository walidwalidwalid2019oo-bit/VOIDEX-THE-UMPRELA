# VOIDEX THE UMBRELLA — Foundation Architecture

**Status:** Proposed foundation  
**Target:** 12 January 2027  
**Scope:** Architecture boundaries and the first secure, testable application foundation

This document defines the boundaries that later implementation must preserve. It does not claim that the listed modules or integrations already exist.

## 1. Product boundary

VOIDEX is the ecosystem shell: navigation, account/session context, permissions, shared infrastructure, module discovery, settings and activity history. It is not a replacement for the applications it hosts.

Each division remains an independently identifiable module with its own routes, data namespace, lifecycle and capability manifest:

| Module | Responsibility | Must remain independent |
|---|---|---|
| PICKEL | Personal assistant experience | Own personality, conversation history and tools |
| VEXA | Evolution of TITAN | Preserve TITAN lineage, capabilities and data migration |
| GAIA | World/agent system | Seven systems: GAIA, APOLLO, HEPHAESTUS, MINERVA, ARTEMIS, POSEIDON, DEMETER |
| Vault | Private file and secret storage | Separate encryption boundary and explicit unlock |
| Record Room | Project records and milestones | Append-oriented history |
| MP3 / Photo / Voice / Video Labs | Media workspaces | Media permissions and independent processing jobs |
| Story Room | Stories and world-building | User-owned creative content |
| Games | PURPLE HAZE and future games | Game runtime isolated from core shell |
| Websites & Business | Website portfolio and customer workflows | Separate customer/business data scope |
| Development | Code, builds, tests and APIs | Sandboxed build jobs; no implicit host access |
| Cybersecurity | Defensive learning and authorized tools | Explicit target authorization and scope limits |

Future rooms (map, search, automation, cloud, multi-model workspace and experimental labs) are capability modules, not privileged exceptions.

## 2. Proposed application layers

Use a modular monolith first; split services only when a measured need justifies the operational cost.

1. **Presentation shell** — navigation, responsive layouts, accessible components and module loading.
2. **Application layer** — use cases such as create project, request permission, upload asset and start a task.
3. **Domain modules** — module-owned rules and data. Cross-module calls go through published interfaces.
4. **Shared platform services** — identity, authorization, audit events, encrypted object storage, job queue, notifications and provider registry.
5. **Adapters** — database, filesystem/object storage, AI providers, media processors and external integrations.

Dependency rule: modules may depend on shared contracts; shared platform code must never import module internals. Avoid a single global assistant service that merges PICKEL, VEXA and GAIA.

## 3. Identity, sessions and authorization

- Give every account an immutable internal ID. Never use a display name or email as the authorization key.
- Model membership and roles at the workspace/project boundary; do not assume one global role grants access everywhere.
- Enforce authorization on the server for every read, write, download, tool call and background job. Hiding a button is not access control.
- Start with least-privilege roles: owner, administrator, editor and viewer. Add module-specific capabilities rather than multiplying global roles.
- Require explicit, revocable grants for sensitive capabilities (microphone, camera, contacts, messages, files, location, cloud actions and cybersecurity targets).
- Bind short-lived sessions to account and device context; rotate refresh credentials and revoke sessions on logout or security events.
- Record security-relevant events without logging passwords, tokens, private file contents or provider secrets.

Every request should resolve to an authorization context containing account ID, workspace ID, module ID, granted capabilities and correlation ID. Missing context means deny.

## 4. Vault security model

The Vault is not an ordinary folder with a lock icon.

- Use envelope encryption: a randomly generated data-encryption key (DEK) per object or small object group; encrypt content with an authenticated cipher such as AES-256-GCM or XChaCha20-Poly1305.
- Wrap DEKs with a key-encryption key (KEK) derived using a password KDF such as Argon2id, or protected by a platform keystore. Store KDF parameters and salts; never store the password or raw KEK.
- Use unique nonces per encryption key and authenticate metadata needed to prevent swapping or tampering.
- Keep recovery separate from the everyday unlock secret. Explain recovery trade-offs before enabling it.
- Encrypt backups and verify restore in tests. Deletion must account for replicas, exports and retention policy.
- Keep provider API keys in server-side secret storage; never bundle them in web assets, APKs, logs or client configuration.
- Treat filenames, previews, thumbnails and search indexes as sensitive metadata unless explicitly designed otherwise.

Before production, commission an independent security review. This document is a design direction, not a cryptographic implementation or certification.

## 5. Shared data and service contracts

Initial core records:

- `Account(id, status, created_at)`
- `Workspace(id, owner_account_id, name)`
- `Membership(workspace_id, account_id, role, status)`
- `ModuleInstallation(id, workspace_id, module_key, version, enabled)`
- `CapabilityGrant(id, workspace_id, module_key, capability, scope, granted_by, expires_at, revoked_at)`
- `Asset(id, workspace_id, module_key, storage_key, media_type, encryption_metadata, created_by)`
- `AuditEvent(id, workspace_id, actor_id, action, resource_type, resource_id, outcome, correlation_id, created_at)`
- `Job(id, workspace_id, module_key, job_type, status, requested_by, idempotency_key)`

Use opaque IDs, UTC timestamps, explicit ownership and workspace-scoped unique constraints. Every tenant-owned query must include workspace scope. Background jobs must re-check the actor's grant at execution time, not only when queued.

## 6. Module manifest and plugin boundary

Each module/plugin declares a manifest:

- stable module key and semantic version;
- owner and human-readable description;
- routes and navigation metadata;
- required and optional capabilities;
- data namespace and migration version;
- supported events and API contract versions;
- health/readiness checks.

Plugins run with no capabilities by default. Grant only named capabilities, scoped to selected workspaces/resources and time-bounded where possible. Third-party plugins must not receive arbitrary database access, filesystem access, or unrestricted shell execution. Validate manifests and signatures before installation; keep an uninstall/export path for module-owned data.

## 7. AI provider and assistant separation

Use a provider adapter interface for model invocation, streaming, usage, cancellation and health. Credentials remain server-side. Apply per-account quotas, rate limits, timeouts, output limits and spend ceilings.

PICKEL, VEXA and GAIA each own their system instructions, memory policy, conversation store and tool allowlist. Shared model providers do not imply shared identity or shared memory. Cross-assistant handoff must be an explicit, auditable action with a minimal context payload and user-visible consent when private data is involved.

For GAIA, expose the seven systems as separately permissioned agents behind GAIA's own orchestration boundary. Do not let one specialist silently inherit another specialist's tools or memory.

## 8. Security and operational defaults

- Deny by default; validate inputs at trust boundaries.
- Use CSRF protection for cookie sessions, secure cookie flags, TLS, content security policy and output encoding.
- Rate-limit login, password recovery, uploads, AI calls and plugin endpoints.
- Scan and size-limit uploads; treat archives and media parsers as untrusted.
- Run builds and code execution in disposable, resource-limited sandboxes with no production credentials.
- For cybersecurity tools, require documented authorization, explicit target allowlists, rate limits and safe stop conditions. No public-target scanning by default.
- Make audit events tamper-evident and restrict access to them.
- Back up databases and encrypted objects; test restore, account isolation and permission revocation.

## 9. Minimum release gates

A milestone is not complete merely because its screen exists. Require:

1. Unit tests for domain rules and permission decisions.
2. Integration tests proving workspace isolation and denied cross-workspace access.
3. Tests for revoked grants, expired sessions and background-job reauthorization.
4. Vault tests for tampering detection, nonce/key handling, backup and restore.
5. Secret scanning and dependency vulnerability checks.
6. Accessibility and responsive UI checks.
7. Reproducible build and artifact verification for each target platform.
8. A documented list of implemented, partial, mocked and not-yet-connected features.

## 10. Incremental build order

**Milestone A — Core shell:** repository structure, design tokens, navigation, module registry, health page and CI.

**Milestone B — Identity boundary:** account/session model, workspace membership, server-side authorization middleware and isolation tests.

**Milestone C — Vault foundation:** encrypted object format, key lifecycle, upload/download flow, recovery decision and restore tests.

**Milestone D — Record Room and Command Center:** audit/event timeline, project registry and status aggregation.

**Milestone E — First integrations:** one module at a time, beginning with a read-only integration and explicit permission grants.

**Milestone F — AI workspace:** provider adapters, budgets and separate PICKEL/VEXA/GAIA boundaries.

**Milestone G — Media, games, development and experimental rooms:** add only behind stable module contracts.

The 12 January 2027 target should be treated as a milestone for a clearly scoped, tested first release—not a promise that every room, assistant, integration or cloud feature will be complete.
