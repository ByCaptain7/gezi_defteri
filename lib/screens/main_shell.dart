// Ana iskelet: Alttaki NavigationBar menüsünü ve 4 sekme arasındaki geçişleri yönetir.
import 'package:material_ui/material_ui.dart';

import '../data/mock_data.dart';
import '../models/country.dart';
import 'country_detail_screen.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'settings_screen.dart';
import 'trip_list_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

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
          weather: mockWeather[country.code], // Veri yoksa null gider
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Sıra, alt menüdeki sekmelerin sırasıyla aynı olmalı
    final screens = [
      HomeScreen(onCountryTap: openCountryDetail), // Veri Provider'dan gelir
      SearchScreen(onCountryTap: openCountryDetail), // Veri Provider'dan gelir
      const TripListScreen(), // Verisini Provider'dan alır
      const SettingsScreen(),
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