
// Ana iskelet: Alttaki NavigationBar menüsünü ve 4 sekme arasındaki geçişleri yönetir.


// Ana iskelet: alt menüyü (NavigationBar) ve seçili sekmeyi yönetir.

import 'package:material_ui/material_ui.dart';

import '../data/mock_data.dart';
import '../models/country.dart';
import '../models/trip_item.dart';
import 'country_detail_screen.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'settings_screen.dart';
import 'trip_list_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    required this.tripList,
    required this.isDarkMode,
    required this.useFahrenheit,
    required this.onToggleTrip,
    required this.onRemoveTrip,
    required this.onVisitedChanged,
    required this.onNoteSaved,
    required this.onDarkModeChanged,
    required this.onUnitChanged,
  });

  // Durum main.dart'tan gelir
  final List<TripItem> tripList;
  final bool isDarkMode;
  final bool useFahrenheit;

  // Değişiklikleri main.dart'a bildiren fonksiyonlar
  final void Function(Country country) onToggleTrip;
  final void Function(TripItem item) onRemoveTrip;
  final void Function(TripItem item, bool visited) onVisitedChanged;
  final void Function(TripItem item, String note, DateTime? plannedDate)
  onNoteSaved;
  final void Function(bool value) onDarkModeChanged;
  final void Function(bool value) onUnitChanged;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selectedIndex = 0; // Uygulama Ülkeler sekmesiyle açılır

  // Ülke Detay hem Ülkeler hem Ara ekranından açıldığı için burada yazıldı.
  void openCountryDetail(Country country) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CountryDetailScreen(
          country: country,
          weather: mockWeather[country.code]!,
          useFahrenheit: widget.useFahrenheit,
          isInTripList: widget.tripList.any(
            (item) => item.country.code == country.code,
          ),
          onToggleTrip: () => widget.onToggleTrip(country),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Sıra, alt menüdeki sekmelerin sırasıyla aynı olmalı
    final screens = [
      HomeScreen(countries: mockCountries, onCountryTap: openCountryDetail),
      SearchScreen(countries: mockCountries, onCountryTap: openCountryDetail),
      TripListScreen(
        tripList: widget.tripList,
        onRemoveTrip: widget.onRemoveTrip,
        onVisitedChanged: widget.onVisitedChanged,
        onNoteSaved: widget.onNoteSaved,
      ),
      SettingsScreen(
        isDarkMode: widget.isDarkMode,
        useFahrenheit: widget.useFahrenheit,
        onDarkModeChanged: widget.onDarkModeChanged,
        onUnitChanged: widget.onUnitChanged,
      ),
    ];

    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.public), label: 'Ülkeler'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Ara'),
          NavigationDestination(
            icon: Icon(Icons.luggage),
            label: 'Gezi Listem',
          ),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Ayarlar'),
        ],
      ),
    );
  }
}
