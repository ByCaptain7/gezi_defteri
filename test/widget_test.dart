// Ekran ve ekran geçişi testleri. İnternete çıkmaz: istekleri MockClient yanıtlar.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gezi_defteri/main.dart';
import 'package:gezi_defteri/models/country.dart';
import 'package:gezi_defteri/providers/countries_provider.dart';
import 'package:gezi_defteri/providers/settings_provider.dart';
import 'package:gezi_defteri/providers/trip_provider.dart';
import 'package:gezi_defteri/widgets/country_card.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

// Testlerde kullanılan örnek ülkeler.
const sampleCountries = [
  Country(
    code: 'TR',
    name: 'Türkiye',
    flag: '🇹🇷',
    capital: 'Ankara',
    region: 'Asya',
    population: 86000000,
    currency: 'Türk lirası (₺)',
    latitude: 39,
    longitude: 35,
  ),
  Country(
    code: 'JP',
    name: 'Japonya',
    flag: '🇯🇵',
    capital: 'Tokyo',
    region: 'Asya',
    population: 124000000,
    currency: 'Japon yeni (¥)',
    latitude: 36,
    longitude: 138,
  ),
  Country(
    code: 'IT',
    name: 'İtalya',
    flag: '🇮🇹',
    capital: 'Roma',
    region: 'Avrupa',
    population: 59000000,
    currency: 'Euro (€)',
    latitude: 42.83,
    longitude: 12.83,
  ),
  // Konumu olmayan, nüfusu küçük ülke
  Country(
    code: 'XX',
    name: 'Konumsuz Ada',
    flag: '🏝️',
    capital: 'Liman',
    region: 'Okyanusya',
    population: 300,
    currency: 'Euro (€)',
  ),
];

// API'nin yerine geçer. Hata vermesi istenen istekler 500 koduyla döner.
class FakeApi {
  bool countriesFail = false;
  bool weatherFail = false;
  List<Country> countries = sampleCountries;
  int countryRequests = 0;
  int weatherRequests = 0;

  Future<http.Response> answer(http.Request request) async {
    if (request.url.host == 'api.open-meteo.com') {
      weatherRequests++;
      final body = File(
        'docs/api_ornekleri/open_meteo_TR.json',
      ).readAsBytesSync();
      return http.Response.bytes(body, weatherFail ? 500 : 200);
    }
    countryRequests++;
    final body = jsonEncode([for (final c in countries) c.toJson()]);
    return http.Response.bytes(utf8.encode(body), countriesFail ? 500 : 200);
  }
}

// Testi sahte API ile çalıştırır; http.get istekleri MockClient'a gider.
void testWithApi(
  String description,
  Future<void> Function(WidgetTester tester, FakeApi api) body,
) {
  testWidgets(description, (tester) async {
    final api = FakeApi();
    await http.runWithClient(
      () => body(tester, api),
      () => MockClient(api.answer),
    );
  });
}

// Uygulamayı main.dart'taki gibi Provider'larla açar.
Future<void> openApp(WidgetTester tester) async {
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TripProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => CountriesProvider()),
      ],
      child: const GeziDefteriApp(),
    ),
  );
  await tester.pumpAndSettle(); // Ülkeler yüklensin
}

// Alt menüdeki sekmeye dokunur.
Future<void> openTab(WidgetTester tester, String label) async {
  await tester.tap(
    find.descendant(of: find.byType(NavigationBar), matching: find.text(label)),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWithApi('Alt menüde 4 sekme vardır ve hepsi açılır', (tester, api) async {
    // Küçük ekranda da taşma olmamalı
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await openApp(tester);
    expect(find.byType(NavigationDestination), findsNWidgets(4));

    for (final label in ['Ara', 'Gezi Listem', 'Ayarlar', 'Ülkeler']) {
      await openTab(tester, label);
      expect(tester.takeException(), isNull);
    }
  });

  testWithApi('Ülke eklenir, not kaydedilir, gidildi olur ve silinir', (
    tester,
    api,
  ) async {
    tester.view.physicalSize = const Size(400, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await openApp(tester);

    // Detaydan listeye ekle ve geri dön
    await tester.tap(find.text('Japonya'));
    await tester.pumpAndSettle();
    expect(find.text('Ülkenin hava durumu'), findsOneWidget);
    expect(find.text('7°C'), findsOneWidget);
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

  testWithApi('Arama ve kıta filtresi çalışır', (tester, api) async {
    await openApp(tester);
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

  testWithApi('Koyu tema ve °F seçimi uygulanır', (tester, api) async {
    await openApp(tester);
    await openTab(tester, 'Ayarlar');

    await tester.tap(find.byType(Switch));
    await tester.tap(find.text('°F'));
    await tester.pumpAndSettle();
    final theme = Theme.of(tester.element(find.byType(NavigationBar)));
    expect(theme.brightness, Brightness.dark);

    await openTab(tester, 'Ülkeler');
    await tester.tap(find.text('Türkiye'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('45°F'), 200); // 7°C = 45°F
    expect(find.text('45°F'), findsOneWidget);
  });

  testWithApi('Ülkeler alınamazsa hata görünür, Tekrar Dene çalışır', (
    tester,
    api,
  ) async {
    api.countriesFail = true;
    await openApp(tester);
    expect(find.textContaining('hata kodu: 500'), findsOneWidget);

    api.countriesFail = false;
    await tester.tap(find.text('Tekrar Dene'));
    await tester.pumpAndSettle();
    expect(find.text('Türkiye'), findsOneWidget);
  });

  testWithApi('Ülke yoksa boş durum görünür', (tester, api) async {
    api.countries = [];
    await openApp(tester);
    expect(find.text('Gösterilecek ülke bulunamadı.'), findsOneWidget);
  });

  testWithApi('Aşağı çekince ülkeler yeniden istenir', (tester, api) async {
    await openApp(tester);
    expect(api.countryRequests, 1);

    await tester.fling(find.text('Türkiye'), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    expect(api.countryRequests, 2);
    expect(find.text('Türkiye'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWithApi('Hava durumu hatasında Tekrar Dene yeni istek atar', (
    tester,
    api,
  ) async {
    tester.view.physicalSize = const Size(400, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    api.weatherFail = true;
    await openApp(tester);
    await tester.tap(find.text('Japonya'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Hava durumu alınamadı'), findsOneWidget);

    // Ekranın yeniden çizilmesi yeni istek atmamalı
    await tester.tap(find.text('Gezi listeme ekle'));
    await tester.pumpAndSettle();
    expect(api.weatherRequests, 1);

    api.weatherFail = false;
    await tester.tap(find.text('Tekrar Dene'));
    await tester.pumpAndSettle();
    expect(find.text('7°C'), findsOneWidget);
    expect(api.weatherRequests, 2);
  });

  testWithApi('Konumu olmayan ülkede hava durumu istenmez', (
    tester,
    api,
  ) async {
    await openApp(tester);
    await tester.tap(find.text('Konumsuz Ada'));
    await tester.pumpAndSettle();
    expect(find.text('300'), findsOneWidget); // "0 milyon" yazmaz
    await tester.scrollUntilVisible(find.text('Hava durumu bilgisi yok'), 200);
    expect(api.weatherRequests, 0);
  });

  testWidgets('Bayrak resmi yüklenemezse emoji görünür', (tester) async {
    // Test ortamında resim isteği hep hata döner
    await tester.pumpWidget(
      MaterialApp(
        home: CountryCard(
          country: const Country(
            code: 'TR',
            name: 'Türkiye',
            flag: '🇹🇷',
            capital: 'Ankara',
            region: 'Asya',
            population: 86000000,
            currency: 'Türk lirası (₺)',
            flagUrl: 'https://flagcdn.com/w320/tr.png',
          ),
          onTap: () {},
        ),
      ),
    );
    expect(find.byType(Image), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('🇹🇷'), findsOneWidget);
  });
}
