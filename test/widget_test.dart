import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:voidex_umbrella/main.dart';
import 'package:voidex_umbrella/core/modules/module_manifest.dart';

void main() {
  testWidgets('VOIDEX dashboard opens with its core identity', (tester) async {
    await tester.pumpWidget(const VoidexApp());

    expect(find.text('VOIDEX'), findsOneWidget);
    expect(find.text('ONE ECOSYSTEM.'), findsOneWidget);
    expect(find.text('PICKEL'), findsOneWidget);
    expect(find.text('VEXA'), findsOneWidget);
    expect(find.text('GAIA'), findsOneWidget);
  });

  testWidgets('bottom navigation opens the rooms page', (tester) async {
    await tester.pumpWidget(const VoidexApp());

    await tester.tap(find.text('Rooms'));
    await tester.pumpAndSettle();

    expect(find.text('Your rooms'), findsOneWidget);
  });

  testWidgets('dashboard room cards are sourced from the module catalog', (tester) async {
    // Use a tall viewport so every catalog-backed room card is built without
    // depending on which nested scrollable a test finder selects.
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const VoidexApp());

    const roomKeys = {
      'vault',
      'record_room',
      'mp3_room',
      'photo_lab',
      'voice_lab',
      'video_lab',
    };
    final rooms = VoidexModuleCatalog.modules
        .where((module) => roomKeys.contains(module.key));

    for (final room in rooms) {
      expect(find.text(room.name.toUpperCase()), findsOneWidget);
    }
  });
}
