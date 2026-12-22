// Ülke Detay ekranı: ülke bilgileri, hava durumu ve listeye ekleme butonu.
// İçeriği sonraki commit'lerde eklenecek.
import 'package:material_ui/material_ui.dart';

import '../models/country.dart';
import '../models/weather.dart';

class CountryDetailScreen extends StatelessWidget {
  const CountryDetailScreen({
    super.key,
    required this.country,
    required this.weather,
    required this.useFahrenheit,
    required this.isInTripList,
    required this.onToggleTrip,
  });

  final Country country;
  final Weather weather;
  final bool useFahrenheit;
  final bool isInTripList;
  final VoidCallback onToggleTrip;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Ülke Detay')));
  }
}
