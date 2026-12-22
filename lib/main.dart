// Uygulamanın başlangıcı: MaterialApp, tema ve uygulama durumu.
//
// Durum yaklaşımı: Gezi listesi, koyu tema ve sıcaklık birimi en üstteki
// GeziDefteriApp içinde tutulur. Ekranlara parametre olarak gönderilir,
// ekranlar da değişiklikleri callback fonksiyonlarıyla buraya bildirir.
// Kalıcı kayıt yoktur; sonraki aşamada Provider + SQLite'a geçilecek.
import 'package:material_ui/material_ui.dart';

import 'models/country.dart';
import 'models/trip_item.dart';
import 'screens/main_shell.dart';

void main() {
  runApp(const GeziDefteriApp());
}

class GeziDefteriApp extends StatefulWidget {
  const GeziDefteriApp({super.key});

  @override
  State<GeziDefteriApp> createState() => _GeziDefteriAppState();
}

class _GeziDefteriAppState extends State<GeziDefteriApp> {
  final List<TripItem> tripList = [];
  bool isDarkMode = false;
  bool useFahrenheit = false;

  // Ülke listede yoksa ekler, varsa çıkarır.
  void toggleTrip(Country country) {
    setState(() {
      if (tripList.any((item) => item.country.code == country.code)) {
        tripList.removeWhere((item) => item.country.code == country.code);
      } else {
        tripList.add(TripItem(country: country));
      }
    });
  }

  void removeTrip(TripItem item) {
    setState(() {
      tripList.remove(item);
    });
  }

  void changeVisited(TripItem item, bool visited) {
    setState(() {
      item.visited = visited;
    });
  }

  void saveNote(TripItem item, String note, DateTime? plannedDate) {
    setState(() {
      item.note = note;
      item.plannedDate = plannedDate;
    });
  }

  void changeDarkMode(bool value) {
    setState(() {
      isDarkMode = value;
    });
  }

  void changeUnit(bool value) {
    setState(() {
      useFahrenheit = value;
    });
  }

  @override
  Widget build(BuildContext context) {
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
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: MainShell(
        tripList: tripList,
        isDarkMode: isDarkMode,
        useFahrenheit: useFahrenheit,
        onToggleTrip: toggleTrip,
        onRemoveTrip: removeTrip,
        onVisitedChanged: changeVisited,
        onNoteSaved: saveNote,
        onDarkModeChanged: changeDarkMode,
        onUnitChanged: changeUnit,
      ),
    );
  }
}
