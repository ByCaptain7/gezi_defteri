// Ülkeler ekranı (başlangıç ekranı): bütün ülkeleri listeler.
import 'package:material_ui/material_ui.dart';

import '../models/country.dart';
import '../widgets/country_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.countries,
    required this.onCountryTap,
  });

  final List<Country> countries;
  final void Function(Country country) onCountryTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gezi Defteri')),
      // ListView.builder sadece ekranda görünen kartları oluşturur
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: countries.length,
        itemBuilder: (context, index) {
          final country = countries[index];
          return CountryCard(
            country: country,
            onTap: () => onCountryTap(country),
          );
        },
      ),
    );
  }
}
