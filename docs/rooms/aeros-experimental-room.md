# AEROS — Experimental Robotics & Aerial Cinema Room

**Status:** Proposed / simulation-first  
**Parent:** VOIDEX THE UMBRELLA → Experimental Rooms  
**Owner module:** AEROS (independent project identity)  
**Initial scope:** Digital design, simulation, camera planning and media workflow only

## 1. Purpose

AEROS is a future VOIDEX room for learning about robotics, autonomous systems and aerial cinematography. It is not a flight-control service and does not authorize or enable real-world drone operation.

AEROS must remain a distinct experimental module. It may use shared VOIDEX services (account, permissions, storage, maps and media library) through documented interfaces, but it must not become part of PICKEL, VEXA or GAIA.

## 2. Initial capabilities

- **Design Studio:** visual concept boards, component research notes and non-operational 3D mockups.
- **Flight Lab (simulation only):** virtual environments for studying basic motion, stability concepts and navigation behavior.
- **Vision Lab:** offline sample-image/video experiments for object detection concepts and camera framing.
- **SkyMap:** map and terrain visualization for fictional or simulation scenes; no live mission planning.
- **Cinema Desk:** shot lists, storyboard, clip organization, editing notes and export hand-off to the user's authorized media tools.
- **Research Notebook:** saved experiments, learning notes, simulation results and safety reviews.

## 3. Explicit non-goals for the first release

The initial AEROS milestone will not:
- connect to or command a physical aircraft;
- generate real flight routes, geofences or autonomous mission files;
- bypass geofencing, remote identification, altitude limits or other safety controls;
- provide instructions for operating in restricted airspace;
- enable payload release, surveillance of people, or flights near crowds;
- claim that a simulated result is safe or legal in the physical world.

## 4. Safety and legal gate for any future hardware work

Any later proposal involving physical equipment must be a separate, reviewed milestone. Before it can be considered, the project owner must verify current Algerian requirements with the competent authorities, obtain all required authorizations, and arrange qualified adult supervision and an appropriate controlled test environment.

No real-world flight feature may be implemented based only on this document. Legal status, device classification, registration, certification, import/acquisition requirements and test permissions must be re-checked at the time of the proposal; this document is not legal advice.

## 5. Module boundary

AEROS may request these shared capabilities through interfaces:
- Identity & Permissions: identify the signed-in user and enforce explicit consent.
- Media Library: store user-selected media with clear ownership and access controls.
- Map Service: render approved map data for visualization.
- Plugin Gateway: allow only reviewed, permission-scoped integrations.
- Audit Events: record configuration changes and access to sensitive media.

AEROS owns its simulation state, project files, research notes and camera-workflow metadata. It must not read the Vault or private media without explicit user action and permission.

## 6. Data and privacy principles

- Process sample media locally where practical.
- Show when media is uploaded to an external service.
- Request only the permissions required for the selected feature.
- Do not collect background location for the initial scope.
- Keep secrets and provider credentials out of source control.
- Provide clear deletion/export controls before storing user projects persistently.

## 7. Suggested delivery sequence

1. Static AEROS room page and project overview.
2. Local-only concept board and shot-list data model.
3. Offline simulation viewer using a vetted simulator or recorded simulation output.
4. Offline media annotation and camera-framing experiments.
5. Permission review, privacy review and tests before any cloud/plugin integration.
6. Separate legal and safety review before considering any physical hardware integration.

## 8. Acceptance criteria for the first AEROS milestone

- AEROS appears as a proposed Experimental Room, not as a completed flight feature.
- Its module identity and boundaries are documented.
- No physical-device control or real flight planning is present.
- No location permission is requested by the initial room.
- Media access is user-initiated and permission-scoped.
- Documentation clearly distinguishes simulation from real-world operation.

## 9. Relationship to the ecosystem

AEROS is an optional experimental room alongside the Vault, Record Room, Photo Lab, Voice Lab, Video Lab, Stories, games and development spaces. It does not change the independent identities or responsibilities of PICKEL, VEXA or GAIA and its seven systems.
