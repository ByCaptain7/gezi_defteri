// Ekran ve ekran geçişi testleri.
import 'package:flutter_test/flutter_test.dart';
import 'package:gezi_defteri/main.dart';
import 'package:material_ui/material_ui.dart';

// Alt menüdeki sekmeye dokunur.
Future<void> openTab(WidgetTester tester, String label) async {
  await tester.tap(
    find.descendant(of: find.byType(NavigationBar), matching: find.text(label)),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Alt menüde 4 sekme vardır ve hepsi açılır', (tester) async {
    // Küçük ekranda da taşma olmamalı
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const GeziDefteriApp());
    expect(find.byType(NavigationDestination), findsNWidgets(4));

    for (final label in ['Ara', 'Gezi Listem', 'Ayarlar', 'Ülkeler']) {
      await openTab(tester, label);
      expect(tester.takeException(), isNull);
    }
  });
}
