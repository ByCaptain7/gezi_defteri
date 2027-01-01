// Ülke Detay ekranı: ülke bilgileri, hava durumu ve listeye ekleme butonu.
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/country.dart';
import '../models/weather.dart';
import '../providers/settings_provider.dart';
import '../providers/trip_provider.dart';
import '../widgets/weather_card.dart';

class CountryDetailScreen extends StatelessWidget {
  const CountryDetailScreen({
    super.key,
    required this.country,
    required this.weather,
  });

  final Country country;
  final Weather? weather; // Hava durumu olmayabilir

  void toggleTrip(BuildContext context) {
    final tripProvider = context.read<TripProvider>();
    tripProvider.toggleTrip(country);

    final message = tripProvider.isInTrip(country.code)
        ? '${country.name} gezi listesine eklendi'
        : '${country.name} gezi listesinden çıkarıldı';
    // Üst üste basılırsa eski mesajın bitmesi beklenmesin
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    // watch: liste veya birim değişince ekran yeniden çizilir
    final isInTripList = context.watch<TripProvider>().isInTrip(country.code);
    final useFahrenheit = context.watch<SettingsProvider>().useFahrenheit;

    return Scaffold(
      // Geri okunu AppBar kendisi ekler
      appBar: AppBar(title: Text(country.name)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              country.flag,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 96),
            ),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.location_city),
                    title: const Text('Başkent'),
                    subtitle: Text(country.capital),
                  ),
                  ListTile(
                    leading: const Icon(Icons.map),
                    title: const Text('Bölge'),
                    subtitle: Text(country.region),
                  ),
                  ListTile(
                    leading: const Icon(Icons.people),
                    title: const Text('Nüfus'),
                    // ~/ tam sayı bölmesidir: 86000000 → 86 milyon
                    subtitle: Text(
                      'Yaklaşık ${country.population ~/ 1000000} milyon',
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.payments),
                    title: const Text('Para birimi'),
                    subtitle: Text(country.currency),
                  ),
                ],
              ),
            ),
            if (weather != null) // Hava durumu yoksa kart gösterilmez
              WeatherCard(
                city: country.capital,
                weather: weather!,
                useFahrenheit: useFahrenheit,
              ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => toggleTrip(context),
              icon: Icon(isInTripList ? Icons.remove : Icons.add),
              label: Text(
                isInTripList ? 'Gezi listemden çıkar' : 'Gezi listeme ekle',
              ),
            ),
          ],
        ),
      ),
    );
  }
}