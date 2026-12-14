# VOIDEX Vault — Security & Encrypted Object Design

**Status:** Proposed design; not implemented or security-certified  
**Parent:** VOIDEX THE UMBRELLA → Vault  
**Scope:** Private user files and secrets, with explicit unlock and workspace isolation

This document turns the high-level Vault principles in the foundation architecture into a reviewable implementation contract. It does not introduce custom cryptography or claim that the current app securely stores secrets.

## 1. Security goals and limits

The Vault should protect stored content against unauthorized access by another account or workspace, storage-provider or backup exposure, accidental cross-module access, undetected ciphertext or authenticated-metadata modification, and stale background jobs continuing after a grant is revoked.

The design does not protect a file while it is open on a compromised or unlocked device, prevent copies made by an authorized user, or guarantee recovery if all recovery material is lost. These limits must be shown in the product's security explanation.

## 2. Trust boundaries

- **Vault module:** owns Vault metadata, unlock state, object lifecycle and access policy.
- **Identity & Authorization:** authenticates the actor and evaluates workspace membership and vault capabilities. The client never decides authorization.
- **Key service / platform keystore adapter:** protects wrapping keys where supported. Select implementation per platform after threat-model review.
- **Encrypted object storage:** stores ciphertext and non-secret format metadata only.
- **Backup adapter:** receives encrypted objects and encrypted recovery material only; it must not receive plaintext keys.
- **Other modules and plugins:** receive no Vault access by default. User-initiated export or sharing is a separate, scoped operation.

The Vault must not expose a generic filesystem path or raw key API to other modules.

## 3. Key hierarchy

For each Vault object or immutable object version, generate a cryptographically random data-encryption key (DEK).

1. Generate the DEK using the platform cryptographically secure random generator.
2. Encrypt object content with an established authenticated-encryption implementation.
3. Wrap the DEK using a key-encryption key (KEK) protected by an approved platform keystore or password-derived key.
4. Store the wrapped DEK beside ciphertext, never the plaintext DEK or KEK.
5. Keep recovery material separate from the everyday unlock secret.

Do not implement cryptographic primitives, KDFs, nonce generation, or key wrapping manually. Select maintained libraries and obtain independent review before production.

### Password-derived protection

If password-based unlock is offered, use a maintained Argon2id implementation with a unique random salt and versioned parameters. Benchmark parameters on supported devices and record them with the key envelope. Enforce input and resource limits to reduce denial-of-service risk. Never store the password or a reusable password verifier in the object record unless the authentication design explicitly requires one.

### Platform-protected keys

Where available, use Android Keystore / iOS Keychain and hardware-backed protection when supported. Record the protection class and migration requirements. A platform key is not automatically portable to a second device; explain this before users rely on it for recovery.

## 4. Encrypted object envelope

Use a versioned envelope. Example logical fields (not a wire-format commitment):

| Field | Purpose | Sensitivity |
|---|---|---|
| format_version | Parser and migration selection | Public |
| object_id | Opaque object identifier | Sensitive metadata |
| workspace_id | Tenant binding | Sensitive metadata |
| module_key | Must be vault | Public |
| content_algorithm | Approved AEAD identifier | Public |
| nonce | Unique nonce for the selected key | Public |
| ciphertext | Encrypted content and authentication tag | Secret |
| wrapped_dek | DEK encrypted under the KEK | Secret |
| kdf_id / kdf_parameters / salt | Password-derived key metadata, if used | Sensitive metadata |
| key_version | Rotation and recovery tracking | Public |
| created_at | Creation timestamp | Sensitive metadata |

Authenticate immutable context as AEAD associated data: format version, object ID, workspace ID, module key, content algorithm and key version. On read, reconstruct this data from trusted server records and reject any mismatch. Never trust a client-supplied workspace ID as the authorization source.

Use a unique nonce for every encryption under a given key. For large files, use a vetted streaming/chunked AEAD format with per-chunk authentication and ordering protection; do not invent a chunk protocol. Reject truncated, reordered, duplicated or mixed-version chunks.

## 5. Metadata and search

Filenames, folder names, thumbnails, tags, sizes and search terms can reveal private information even when file bytes are encrypted.

- Keep sensitive metadata encrypted where practical.
- Do not create plaintext thumbnails or previews in shared caches.
- Do not index Vault content in global search by default.
- If local search is added, keep its index inside the protected Vault boundary and clear it on lock/logout according to platform capabilities.
- Server-side search over encrypted data requires a separate privacy and threat-model decision; it is not implied by this design.

## 6. Unlock, lock and session behavior

- Unlock is explicit and separate from signing into the VOIDEX account.
- Keep decrypted keys in memory only as long as required; minimize copies and clear references on lock, logout, timeout and account switch.
- Do not persist plaintext DEKs, passwords, recovery phrases or decrypted file contents in preferences, logs, crash reports or analytics.
- Re-authenticate for destructive actions, recovery changes and exports.
- Lock on explicit user request and security-sensitive transitions. Background jobs must not silently unlock the Vault.
- A device screen lock or app lock is not a substitute for server-side authorization.

## 7. Authorization contract

Every operation requires workspace authorization and the exact Vault capability:

- vault.asset.list
- vault.asset.read
- vault.asset.create
- vault.asset.update
- vault.asset.delete
- vault.asset.export
- vault.recovery.manage

Capabilities must be resource-scoped where possible. A module/plugin must not inherit a user's Vault grants merely because it runs inside VOIDEX. Cross-module access requires an explicit user-visible export/share grant with a narrow resource list, purpose and expiry.

The server must authorize list, metadata read, ciphertext download, key-envelope access, export and delete independently. Re-check grants when queued jobs execute. Missing authorization context or an unavailable policy service means deny.

## 8. Rotation, recovery and deletion

- **DEK rotation:** create a new object version and re-encrypt content when required; do not reuse a nonce or silently mutate an immutable ciphertext version.
- **KEK rotation:** re-wrap DEKs under the new KEK where possible; track completion and retain a reviewed rollback/recovery path.
- **Password change:** re-wrap key material; changing the account password must not silently destroy Vault access.
- **Recovery:** present explicit trade-offs before enabling recovery. Recovery material must be generated and stored separately from the primary device/session. Do not promise recovery if every key path is lost.
- **Deletion:** remove object metadata, ciphertext, thumbnails, local caches, search entries and backup copies according to a documented retention schedule. Explain that remote backup expiry may not be instantaneous. Record a metadata-only audit event.

## 9. Threat and abuse cases

| Threat | Required control |
|---|---|
| User changes workspace ID in a request | Server derives and checks workspace scope from trusted records |
| Ciphertext or metadata is modified | AEAD authentication fails; reject without returning partial plaintext |
| Object is copied into another workspace | Workspace-bound associated data and server authorization reject it |
| Nonce is accidentally reused | Library-managed nonce strategy and per-key uniqueness tests |
| Plugin attempts to enumerate Vault files | No default Vault capability; deny and audit |
| Queued export runs after revocation | Re-authorize at execution and before each sensitive step |
| Crash report captures a secret | Redaction rules and tests; no key/content logging |
| Device is lost while unlocked | Short unlock lifetime, platform protection and documented residual risk |
| Backup provider is compromised | Only ciphertext and wrapped key material are backed up |
| User loses all recovery paths | Clear warning; no false recovery promise |

## 10. Required verification before any real user data

1. Unit tests for envelope version parsing, associated-data binding and error handling.
2. Tamper tests for ciphertext, tag, nonce, object ID, workspace ID, module key and key version.
3. Tests for unique nonce generation and key separation across objects.
4. Cross-workspace and cross-module authorization tests.
5. Revocation tests for active downloads and queued export/delete jobs.
6. Lock/logout/account-switch tests proving plaintext keys are not persisted.
7. Backup/restore tests using only encrypted artifacts.
8. Migration and key-rotation tests across supported app versions.
9. Secret/log/crash-report scanning.
10. Independent cryptographic and application security review before production use.

## 11. Delivery sequence

- **V0 — Design review:** approve threat model, platform support matrix, crypto library choices and recovery policy.
- **V1 — Local prototype:** test envelope handling with synthetic files only; no real secrets or cloud sync.
- **V2 — Authorization integration:** server-side scoped Vault capabilities and isolation tests.
- **V3 — Encrypted storage:** upload/download ciphertext, key envelopes and integrity verification.
- **V4 — Recovery and backups:** implement only after recovery trade-offs and restore tests are approved.
- **V5 — Production gate:** independent review, incident response, deletion policy and user-facing security explanation.

## 12. Explicit non-goals

This document does not implement encryption, authentication, key storage, cloud backup, secure deletion or recovery. It does not certify a library or platform. No production secrets or real personal files should be placed in the Vault until implementation, testing and independent review are complete.
