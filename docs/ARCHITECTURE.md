# VOIDEX Architecture — Initial Proposal

**Status:** Draft — decisions must be reviewed before implementation.

## 1. Product shape

VOIDEX THE UMBRELLA should be a modular ecosystem, not one tightly coupled application. Its central shell provides navigation and shared services; each division remains a separate module that can evolve independently.

## 2. High-level layers

1. **Experience layer** — dashboard, navigation, room interfaces, accessibility and themes.
2. **Identity and access layer** — accounts, sessions, roles, permissions and device management.
3. **Core services** — search, notifications, project registry, file metadata, sync coordination and audit events.
4. **Module layer** — AI, Vault, Creative Labs, Development, Games, Websites/Business, Cybersecurity and Archive.
5. **Integration layer** — provider adapters, APIs and optional external services.

## 3. First-class modules

| Module | Responsibility |
|---|---|
| Core | Dashboard, project registry, global search and settings |
| AI | PICKEL, VEXA, GAIA and model-provider adapters |
| Vault | Protected storage, secrets and backup workflows |
| Archive | Record Room, timeline, museum and project history |
| Creative | Photo, Voice, Video, MP3 and Story rooms |
| Development | Code, API, build, test and documentation tools |
| Games | Game library and development spaces |
| Websites & Business | Sites, deployments, inquiries and project tracking |
| Cybersecurity | Defensive learning and authorized security tools |

## 4. Important boundaries

- The Vault must not store plaintext passwords or API keys.
- Secrets should be protected using platform-appropriate secure storage and encryption; key handling must be designed before implementation.
- AI providers must be accessed through replaceable adapters. Never expose provider secrets in client-side code.
- Modules request only the permissions they need.
- External integrations must show their connection state and fail clearly when unavailable.
- Keep user data exportable and backups restorable.
- Record meaningful security and account events without collecting unnecessary personal data.
- Cybersecurity tools must be limited to systems and environments the user is authorized to test.

## 5. Suggested module contract

Each module should define:
- A stable module ID and display name.
- Its routes/screens and navigation entry.
- Required permissions.
- Services it provides and consumes.
- Data it owns and its export format.
- Health/status reporting.
- Tests and documentation.

Modules should communicate through documented interfaces rather than reaching into one another's internal data.

## 6. Initial implementation sequence

1. Confirm target platform and technology stack.
2. Create the repository structure and contribution conventions.
3. Build the app shell and responsive navigation.
4. Add a project registry with placeholder module manifests.
5. Implement account/session boundaries and permission checks.
6. Design and threat-model the Vault before storing sensitive information.
7. Add one module at a time, with tests and clear integration status.

## 7. Open decisions

- First release platform: Android, web, desktop, or a staged combination?
- Preferred frontend and backend stack?
- Authentication provider and account ownership model?
- Local-first storage, cloud-first storage, or hybrid?
- Which Vault data types are in the first release?
- Which AI providers are intended for the first working integration?

## 8. Release discipline

Target date: **12 January 2027**.

A feature is considered complete only when its implementation exists, its core behavior has been tested, failures are handled, and its documentation reflects reality.
