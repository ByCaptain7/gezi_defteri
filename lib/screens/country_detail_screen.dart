// Ülke Detay ekranı: ülke bilgileri, hava durumu ve listeye ekleme butonu.
import 'package:material_ui/material_ui.dart';

import '../models/country.dart';
import '../models/weather.dart';
import '../widgets/weather_card.dart';

class CountryDetailScreen extends StatefulWidget {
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
  State<CountryDetailScreen> createState() => _CountryDetailScreenState();
}

class _CountryDetailScreenState extends State<CountryDetailScreen> {
  // Buton yazısının hemen değişmesi için bu bilgi ekranda da tutulur
  late bool isInTripList = widget.isInTripList;

  void toggleTrip() {
    widget.onToggleTrip(); // Asıl liste main.dart'ta güncellenir
    setState(() {
      isInTripList = !isInTripList;
    });

    final message = isInTripList
        ? '${widget.country.name} gezi listesine eklendi'
        : '${widget.country.name} gezi listesinden çıkarıldı';
    // Üst üste basılırsa eski mesajın bitmesi beklenmesin
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final country = widget.country;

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
            WeatherCard(
              city: country.capital,
              weather: widget.weather,
              useFahrenheit: widget.useFahrenheit,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: toggleTrip,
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
