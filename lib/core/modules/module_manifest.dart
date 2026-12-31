/// Lightweight, dependency-free catalog of VOIDEX feature boundaries.
///
/// This catalog describes modules; it does not install, enable, or grant access
/// to them. Runtime permissions must be decided by an authorization service.
enum ModuleAvailability {
  foundation,
  planned,
}

enum ModuleArea {
  ai,
  privacy,
  archive,
  creative,
  games,
  productivity,
  security,
  platform,
}

class ModuleManifest {
  const ModuleManifest({
    required this.key,
    required this.name,
    required this.summary,
    required this.area,
    this.availability = ModuleAvailability.planned,
    this.requiredCapabilities = const <String>[],
  });

  /// Stable machine identifier. Do not use [name] for authorization.
  final String key;
  final String name;
  final String summary;
  final ModuleArea area;
  final ModuleAvailability availability;

  /// Informational declarations only; an empty list grants nothing.
  final List<String> requiredCapabilities;
}

class GaiaSystemManifest {
  const GaiaSystemManifest({
    required this.key,
    required this.name,
    required this.responsibility,
  });

  final String key;
  final String name;
  final String responsibility;
}

abstract final class VoidexModuleCatalog {
  static const modules = <ModuleManifest>[
    ModuleManifest(
      key: 'pickel',
      name: 'PICKEL',
      summary: 'Independent personal assistant and workspace.',
      area: ModuleArea.ai,
    ),
    ModuleManifest(
      key: 'vexa',
      name: 'VEXA',
      summary: 'Independent evolution of TITAN, preserving its lineage.',
      area: ModuleArea.ai,
    ),
    ModuleManifest(
      key: 'gaia',
      name: 'GAIA',
      summary: 'Independent orchestration boundary for seven specialist systems.',
      area: ModuleArea.ai,
    ),
    ModuleManifest(
      key: 'vault',
      name: 'The Vault',
      summary: 'Private files and notes with a separate encryption boundary.',
      area: ModuleArea.privacy,
    ),
    ModuleManifest(
      key: 'record_room',
      name: 'Record Room',
      summary: 'Project history, milestones and append-oriented records.',
      area: ModuleArea.archive,
    ),
    ModuleManifest(
      key: 'mp3_room',
      name: 'MP3 Room',
      summary: 'Personal and authorized audio library.',
      area: ModuleArea.creative,
    ),
    ModuleManifest(
      key: 'photo_lab',
      name: 'Photo Lab',
      summary: 'Image organization and creative workflows.',
      area: ModuleArea.creative,
    ),
    ModuleManifest(
      key: 'voice_lab',
      name: 'Voice Lab',
      summary: 'Voice recording and authorized audio generation workflows.',
      area: ModuleArea.creative,
    ),
    ModuleManifest(
      key: 'video_lab',
      name: 'Video Lab',
      summary: 'Video editing and media workflows.',
      area: ModuleArea.creative,
    ),
    ModuleManifest(
      key: 'story_room',
      name: 'Stories',
      summary: 'Stories, characters and world-building.',
      area: ModuleArea.creative,
    ),
    ModuleManifest(
      key: 'purple_haze',
      name: 'PURPLE HAZE',
      summary: 'An independently managed game project.',
      area: ModuleArea.games,
    ),
    ModuleManifest(
      key: 'games',
      name: 'Games',
      summary: 'Library for PURPLE HAZE and future original games.',
      area: ModuleArea.games,
    ),
    ModuleManifest(
      key: 'websites',
      name: 'Websites',
      summary: 'Website portfolio and project operations.',
      area: ModuleArea.productivity,
    ),
    ModuleManifest(
      key: 'development',
      name: 'Development',
      summary: 'Code, documentation, tests and sandboxed build workflows.',
      area: ModuleArea.productivity,
    ),
    ModuleManifest(
      key: 'cybersecurity',
      name: 'Cybersecurity',
      summary: 'Defensive learning and explicitly authorized testing.',
      area: ModuleArea.security,
    ),
    ModuleManifest(
      key: 'multi_model_ai',
      name: 'Multi-model AI',
      summary: 'Provider-neutral model workspace; assistant identities stay separate.',
      area: ModuleArea.ai,
    ),
    ModuleManifest(
      key: 'plugin_gallery',
      name: 'Plugins',
      summary: 'Discoverable extensions with explicit capability grants.',
      area: ModuleArea.platform,
    ),
    ModuleManifest(
      key: 'search',
      name: 'Search',
      summary: 'Scoped search across permitted ecosystem content.',
      area: ModuleArea.platform,
    ),
    ModuleManifest(
      key: 'maps',
      name: 'Maps',
      summary: 'Location-aware features behind explicit location permission.',
      area: ModuleArea.platform,
    ),
    ModuleManifest(
      key: 'automation',
      name: 'Automation',
      summary: 'User-authorized workflows with revocable capabilities.',
      area: ModuleArea.platform,
    ),
    ModuleManifest(
      key: 'cloud',
      name: 'Cloud',
      summary: 'Optional synchronized storage and shared services.',
      area: ModuleArea.platform,
    ),
    ModuleManifest(
      key: 'experimental_labs',
      name: 'Experimental Labs',
      summary: 'Future experiments isolated behind module boundaries.',
      area: ModuleArea.platform,
    ),
  ];

  /// GAIA-owned specialists; they are not separate top-level assistants.
  static const gaiaSystems = <GaiaSystemManifest>[
    GaiaSystemManifest(
      key: 'gaia',
      name: 'GAIA',
      responsibility: 'Role definition pending an owner-approved specification.',
    ),
    GaiaSystemManifest(
      key: 'apollo',
      name: 'APOLLO',
      responsibility: 'Role definition pending an owner-approved specification.',
    ),
    GaiaSystemManifest(
      key: 'hephaestus',
      name: 'HEPHAESTUS',
      responsibility: 'Role definition pending an owner-approved specification.',
    ),
    GaiaSystemManifest(
      key: 'minerva',
      name: 'MINERVA',
      responsibility: 'Role definition pending an owner-approved specification.',
    ),
    GaiaSystemManifest(
      key: 'artemis',
      name: 'ARTEMIS',
      responsibility: 'Role definition pending an owner-approved specification.',
    ),
    GaiaSystemManifest(
      key: 'poseidon',
      name: 'POSEIDON',
      responsibility: 'Role definition pending an owner-approved specification.',
    ),
    GaiaSystemManifest(
      key: 'demeter',
      name: 'DEMETER',
      responsibility: 'Role definition pending an owner-approved specification.',
    ),
  ];

  static ModuleManifest? findByKey(String key) {
    for (final module in modules) {
      if (module.key == key) return module;
    }
    return null;
  }

  static bool get hasUniqueModuleKeys =>
      modules.map((module) => module.key).toSet().length == modules.length;

  static bool get hasUniqueGaiaSystemKeys =>
      gaiaSystems.map((system) => system.key).toSet().length ==
      gaiaSystems.length;
}
