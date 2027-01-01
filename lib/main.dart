// Uygulamanın başlangıcı: Provider kayıtları, MaterialApp ve tema.
//
// Durum yaklaşımı: Gezi listesi TripProvider'da, ayarlar SettingsProvider'da,
// ülke listesi CountriesProvider'da tutulur. Ekranlar bunlara context ile ulaşır.
// Kalıcı kayıt yoktur; sonraki aşamada SQLite eklenecek.
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'providers/countries_provider.dart';
import 'providers/settings_provider.dart';
import 'providers/trip_provider.dart';
import 'screens/main_shell.dart';

void main() {
  runApp(
    // Provider'lar en üstte olunca tüm ekranlar erişebilir
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TripProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => CountriesProvider()),
      ],
      child: const GeziDefteriApp(),
    ),
  );
}

class GeziDefteriApp extends StatelessWidget {
  const GeziDefteriApp({super.key});

  @override
  Widget build(BuildContext context) {
    // watch: ayar değişince MaterialApp yeniden çizilir
    final settings = context.watch<SettingsProvider>();

    return MaterialApp(
      title: 'Gezi Defteri',
      debugShowCheckedModeBanner: false,

      // Takvim ve geri butonu gibi hazır yazılar Türkçe görünsün
      locale: const Locale('tr', 'TR'),
      supportedLocales: const [Locale('tr', 'TR')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,

      // Açık ve koyu tema aynı ana renkten üretilir
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: settings.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: const MainShell(),
    );
  }
}