# VOIDEX THE UMBRELLA — Module Boundaries (v0.1)

**Status:** Architecture proposal for the foundation preview  
**Target:** 12 January 2027  
**Design theme:** near-black surfaces, orange accents, restrained gold highlights

This document defines ownership boundaries before integrations are implemented. It is a contract for future code, not a claim that the modules or services below are already functional.

## 1. Architecture rules

1. Each product module owns its identity, state, settings, presentation and lifecycle.
2. Modules communicate through documented interfaces and shared services; they do not import another module's private implementation.
3. Shared services provide capabilities, not product personalities. They must not turn PICKEL, VEXA and GAIA into one assistant.
4. A module receives only the permissions required for the action the user requested.
5. The shell may discover and launch modules, but it must not own their internal business logic.
6. Every integration is marked as planned, implemented, connected or verified. A screen or catalog entry is not proof of a working integration.
7. The initial release favors a small reliable shell over many unfinished feature screens.

## 2. Product module ownership

| Module | Owns | Must remain separate from |
|---|---|---|
| PICKEL | Personal-assistant experience, its personality, preferences and conversation history | VEXA and GAIA |
| VEXA | TITAN successor identity, its own model/provider configuration, tools and history | PICKEL and GAIA |
| GAIA | GAIA's own orchestration and the seven-system workspace below | PICKEL and VEXA |
| Vault | Private file/secret storage, encryption metadata and access policy | General media library and Record Room |
| Record Room | Project events, milestones, changelog and audit-friendly records | Vault secret payloads |
| MP3 Room | User-managed audio library and playback metadata | Voice Lab source projects |
| Photo Lab | Image projects, edits and export metadata | Vault access policy |
| Voice Lab | Recording and voice-production projects | PICKEL/VEXA/GAIA identity |
| Video Lab | Video projects and render/export metadata | General file custody |
| Stories | Fiction, characters and world-building projects | User identity and account records |
| Games | Game launchers, game-specific saves and project links, including PURPLE HAZE | Core shell and other game internals |
| Websites | Website projects, domains metadata and deployment records | Account authentication secrets |
| Development | Code projects, build/test records and documentation | Other modules' private source |
| Defensive Cybersecurity | Authorized learning labs, defensive checks and findings | Unapproved targets or actions |

### GAIA's seven systems

GAIA is one product module with seven named systems. Keep each system independently addressable and versionable:

- **GAIA** — central coordination and shared context for the GAIA family.
- **APOLLO** — system identity and scope to be specified before implementation.
- **HEPHAESTUS** — system identity and scope to be specified before implementation.
- **MINERVA** — system identity and scope to be specified before implementation.
- **ARTEMIS** — system identity and scope to be specified before implementation.
- **POSEIDON** — system identity and scope to be specified before implementation.
- **DEMETER** — system identity and scope to be specified before implementation.

Do not invent capabilities for the six specialist systems. Their detailed responsibilities require product decisions and separate acceptance criteria.

## 3. Shell and shared services

The VOIDEX shell is responsible for:
- Navigation, module discovery and launch.
- Global visual tokens and responsive layout.
- Account/session presentation.
- Permission prompts and clear access-denied states.
- Notifications and deep-link routing.
- A module registry containing stable IDs, display names, versions and availability state.

The shell is not an AI agent and does not absorb module conversations.

Shared services are replaceable interfaces:

| Service | Responsibility | Boundary |
|---|---|---|
| Identity | Sign-in session and stable account subject | Never expose credentials to feature modules |
| Authorization | Capability checks for each operation | Default deny; no permission inheritance by accident |
| Storage | File metadata and storage operations | Vault encryption remains Vault-owned |
| Search | Search only over sources the current account can access | Re-check authorization when opening a result |
| Cloud sync | Sync eligible metadata and user-selected content | No silent upload of Vault plaintext |
| Model gateway | Provider routing and normalized model requests | Provider keys stay server-side or in a secure secret store |
| Plugin host | Manifest validation, permissions and lifecycle | Plugins are untrusted and isolated by default |
| Automation | User-approved triggers and actions | Require scope, preview and revocation |
| Maps | Location/map features when explicitly enabled | Request location only when needed |

Each service should have a small interface and a fake/in-memory implementation for tests before a live integration is selected.

## 4. Permission model

Use capability-based permissions, scoped to both a module and an action.

Initial capability vocabulary:
- `profile.read`
- `files.read`
- `files.create`
- `vault.read`
- `vault.write`
- `media.import`
- `media.export`
- `project.read`
- `project.write`
- `network.request`
- `automation.run`
- `device.microphone`
- `device.camera`
- `device.location`

Rules:
1. Default deny.
2. Ask at the point of use and explain why access is needed.
3. Grant the narrowest resource and shortest useful duration.
4. Keep Vault capabilities separate from ordinary file capabilities.
5. A plugin cannot grant permissions to itself or another plugin.
6. Revocation takes effect on the next operation; cached grants must not outlive their scope.
7. Record security-relevant grants and revocations without recording secret values.

## 5. Vault security contract

The Vault is a security boundary, not just a folder screen.

- Encrypt content before it leaves the trusted client boundary.
- Use a vetted platform cryptography library; do not invent a cipher or key-derivation scheme.
- Use authenticated encryption with a unique nonce per encryption operation.
- Keep key-encryption keys separate from encrypted content and metadata.
- Never store plaintext passwords, recovery phrases, API keys or raw encryption keys in logs, analytics, crash reports or ordinary preferences.
- Do not upload plaintext Vault content to cloud sync, search indexing, AI providers or plugins.
- Make export and sharing explicit, scoped and user initiated.
- Design recovery before release; do not promise recovery if the required key material is unavailable.
- Test wrong-key, modified-ciphertext, revoked-access and interrupted-write cases.

Implementation is blocked until the cryptographic library, key lifecycle, recovery approach and threat model are reviewed.

## 6. Plugin and multi-model boundaries

A plugin manifest should declare:
- Stable plugin ID and version.
- Publisher identity.
- Requested capabilities and reason for each.
- Entry points and supported module APIs.
- Network destinations, if any.
- Data handling and retention description.

The host validates the manifest, shows the requested permissions, and can disable or revoke the plugin. Model providers are adapters behind the model gateway; provider credentials are never shipped in the client app.

## 7. Module lifecycle and status

Every module should expose a small descriptor:

```text
ModuleDescriptor
  id
  displayName
  version
  status: planned | implemented | connected | verified
  requiredCapabilities[]
  entryRoute
```

Lifecycle:
1. Discover descriptor.
2. Check compatibility.
3. Resolve required capabilities.
4. Launch module through its public entry point.
5. Record a minimal lifecycle event.
6. Release module resources on close.

A module must remain usable or fail clearly when an optional integration is unavailable.

## 8. Suggested repository shape

This is a target structure, not a claim that these folders already exist:

```text
lib/
  app/                 # shell, routing, theme, module registry
  core/
    identity/
    authorization/
    storage/
    search/
    cloud/
    model_gateway/
    plugin_host/
    automation/
  modules/
    pickel/
    vexa/
    gaia/
      gaia/
      apollo/
      hephaestus/
      minerva/
      artemis/
      poseidon/
      demeter/
    vault/
    record_room/
    mp3_room/
    photo_lab/
    voice_lab/
    video_lab/
    stories/
    games/
    websites/
    development/
    cybersecurity/
test/
  architecture/
  core/
  modules/
docs/
  architecture/
```

Do not create empty folders for every future feature solely to make the tree look complete. Add a module when it has a descriptor, interface, owner and test.

## 9. Foundation-preview acceptance criteria

- [ ] Shell can list and launch at least one real module through a registry.
- [ ] PICKEL, VEXA and GAIA have distinct IDs and descriptors.
- [ ] GAIA lists all seven systems without inventing unapproved capabilities.
- [ ] Authorization defaults to deny and is unit-tested.
- [ ] Module code cannot read another module's private state directly.
- [ ] Vault design has a reviewed threat model before any real secret storage ships.
- [ ] All planned/unavailable features are visibly labeled as such.
- [ ] Black/orange/gold theme tokens are centralized rather than copied across modules.

## 10. Out of scope for the foundation preview

- Production account backend or public cloud deployment.
- Real payment/subscription features.
- Unreviewed plugin execution.
- Live AI-provider credentials in the mobile app.
- Unencrypted Vault sync or indexing.
- Unapproved cybersecurity scanning.
- Claims that every listed room is complete by 12 January 2027.

---

**Decision rule:** when a feature crosses a module boundary, add or update a public interface and a permission test first. Do not solve cross-module access by importing another module's private code.
