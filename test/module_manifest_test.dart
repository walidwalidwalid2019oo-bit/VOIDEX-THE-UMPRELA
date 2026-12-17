import 'package:flutter_test/flutter_test.dart';
import 'package:voidex_umbrella/core/modules/module_manifest.dart';

void main() {
  group('VOIDEX module catalog', () {
    test('uses unique stable keys', () {
      expect(VoidexModuleCatalog.hasUniqueModuleKeys, isTrue);
      expect(VoidexModuleCatalog.hasUniqueGaiaSystemKeys, isTrue);
    });

    test('keeps PICKEL, VEXA and GAIA as separate top-level modules', () {
      final assistantKeys = VoidexModuleCatalog.modules
          .where((module) => const {'pickel', 'vexa', 'gaia'}.contains(module.key))
          .map((module) => module.key)
          .toSet();

      expect(assistantKeys, {'pickel', 'vexa', 'gaia'});
      expect(VoidexModuleCatalog.findByKey('pickel'), isNotNull);
      expect(VoidexModuleCatalog.findByKey('vexa'), isNotNull);
      expect(VoidexModuleCatalog.findByKey('gaia'), isNotNull);
    });

    test('keeps the seven specialist systems inside GAIA', () {
      expect(VoidexModuleCatalog.gaiaSystems, hasLength(7));
      expect(
        VoidexModuleCatalog.gaiaSystems.map((system) => system.key),
        containsAll([
          'gaia',
          'apollo',
          'hephaestus',
          'minerva',
          'artemis',
          'poseidon',
          'demeter',
        ]),
      );
      expect(VoidexModuleCatalog.findByKey('apollo'), isNull);
    });

    test('planned modules request no capabilities by default', () {
      for (final module in VoidexModuleCatalog.modules) {
        expect(module.availability, ModuleAvailability.planned);
        expect(module.requiredCapabilities, isEmpty);
      }
    });

    test('unknown module keys return null', () {
      expect(VoidexModuleCatalog.findByKey('not_a_module'), isNull);
    });
  });
}
