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

  testWidgets('Ülke eklenir, not kaydedilir, gidildi olur ve silinir', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const GeziDefteriApp());

    // Detaydan listeye ekle ve geri dön
    await tester.tap(find.text('Japonya'));
    await tester.pumpAndSettle();
    expect(find.text('9°C'), findsWidgets);
    await tester.tap(find.text('Gezi listeme ekle'));
    await tester.pump();
    expect(find.text('Japonya gezi listesine eklendi'), findsOneWidget);
    expect(find.text('Gezi listemden çıkar'), findsOneWidget);
    await tester.tap(find.byTooltip('Geri'));
    await tester.pumpAndSettle(const Duration(seconds: 5));

    // Boş not kabul edilmez
    await openTab(tester, 'Gezi Listem');
    await tester.tap(find.byTooltip('Not ekle / düzenle'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();
    expect(find.text('Not boş olamaz'), findsOneWidget);

    // Not ve tarih listeye geri döner
    await tester.enterText(find.byType(TextFormField), 'Kiraz çiçekleri');
    await tester.tap(find.text('Planlanan tarih seç'));
    await tester.pumpAndSettle();
    await tester.tap(
      find
          .descendant(
            of: find.byType(DatePickerDialog),
            matching: find.byType(TextButton),
          )
          .last,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Kiraz çiçekleri'), findsOneWidget);
    expect(find.textContaining('Planlanan tarih:'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(find.textContaining('Gidildi'), findsOneWidget);

    // Vazgeç denirse kalır, Sil denirse silinir
    for (final answer in ['Vazgeç', 'Sil']) {
      await tester.drag(find.byType(Dismissible), const Offset(-350, 0));
      await tester.pumpAndSettle();
      await tester.tap(find.text(answer));
      await tester.pumpAndSettle();
      expect(
        find.byType(Dismissible),
        answer == 'Sil' ? findsNothing : findsOneWidget,
      );
    }
    expect(find.textContaining('Gezi listeniz boş'), findsOneWidget);
  });

  testWidgets('Arama ve kıta filtresi çalışır', (tester) async {
    await tester.pumpWidget(const GeziDefteriApp());
    await openTab(tester, 'Ara');

    await tester.enterText(find.byType(TextField), 'ital');
    await tester.pumpAndSettle();
    expect(find.text('İtalya'), findsOneWidget);
    expect(find.text('Japonya'), findsNothing);

    // İtalya Asya'da olmadığı için sonuç kalmaz
    await tester.tap(find.widgetWithText(ChoiceChip, 'Asya'));
    await tester.pumpAndSettle();
    expect(find.text('Aramanıza uygun ülke bulunamadı.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Türkiye'));
    await tester.pumpAndSettle();
    expect(find.text('Ankara'), findsOneWidget);
  });

  testWidgets('Koyu tema ve °F seçimi uygulanır', (tester) async {
    await tester.pumpWidget(const GeziDefteriApp());
    await openTab(tester, 'Ayarlar');

    await tester.tap(find.byType(Switch));
    await tester.tap(find.text('°F'));
    await tester.pumpAndSettle();
    final theme = Theme.of(tester.element(find.byType(NavigationBar)));
    expect(theme.brightness, Brightness.dark);

    await openTab(tester, 'Ülkeler');
    await tester.tap(find.text('Türkiye'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('37°F'), 200); // 3°C = 37°F
    expect(find.text('37°F'), findsOneWidget);
  });
}
