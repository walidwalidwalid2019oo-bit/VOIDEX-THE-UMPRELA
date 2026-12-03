import 'package:flutter_test/flutter_test.dart';
import 'package:voidex_umbrella/main.dart';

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
}
