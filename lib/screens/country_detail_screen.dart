// Ülke Detay ekranı: ülke bilgileri, hava durumu ve listeye ekleme butonu.
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/country.dart';
import '../models/weather.dart';
import '../providers/settings_provider.dart';
import '../providers/trip_provider.dart';
import '../services/api_exception.dart';
import '../services/weather_api_service.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import '../widgets/weather_card.dart';

class CountryDetailScreen extends StatefulWidget {
  const CountryDetailScreen({super.key, required this.country});

  final Country country;

  @override
  State<CountryDetailScreen> createState() => _CountryDetailScreenState();
}

class _CountryDetailScreenState extends State<CountryDetailScreen> {
  Future<Weather>? weatherFuture; // Konum bilinmiyorsa null kalır

  @override
  void initState() {
    super.initState();
    // build içinde olsaydı her çizimde yeni istek atılırdı
    final country = widget.country;
    if (country.latitude != 0 || country.longitude != 0) {
      weatherFuture = fetchWeather();
    }
  }

  Future<Weather> fetchWeather() {
    return WeatherApiService().fetchWeather(
      widget.country.latitude,
      widget.country.longitude,
    );
  }

  // "Tekrar Dene" butonu bunu çağırır; yeni bir istek başlatır.
  void retryWeather() {
    setState(() {
      weatherFuture = fetchWeather();
    });
  }

  void toggleTrip() {
    final country = widget.country;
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

  // Küçük ülkelerde "0 milyon" yazmasın diye 1 milyonun altı tam yazılır.
  String populationText(int population) {
    if (population < 1000000) {
      return '$population';
    }
    // ~/ tam sayı bölmesidir: 86000000 → 86 milyon
    return 'Yaklaşık ${population ~/ 1000000} milyon';
  }

  // Hava durumu bölümü: yükleniyor, hata, kart veya "bilgi yok" yazısı.
  Widget buildWeather(bool useFahrenheit) {
    if (weatherFuture == null) {
      return const Card(
        child: ListTile(
          leading: Icon(Icons.cloud_off),
          title: Text('Hava durumu bilgisi yok'),
        ),
      );
    }
    return FutureBuilder<Weather>(
      future: weatherFuture,
      builder: (context, snapshot) {
        // Tekrar denenirken eski hata görünmesin diye önce bu kontrol edilir
        if (snapshot.connectionState != ConnectionState.done) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: LoadingView(),
          );
        }
        if (snapshot.hasError) {
          final error = snapshot.error;
          return ErrorView(
            message: error is ApiException
                ? error.message
                : 'Hava durumu alınamadı.',
            onRetry: retryWeather,
          );
        }
        return WeatherCard(
          weather: snapshot.data!,
          useFahrenheit: useFahrenheit,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final country = widget.country;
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
                    subtitle: Text(populationText(country.population)),
                  ),
                  ListTile(
                    leading: const Icon(Icons.payments),
                    title: const Text('Para birimi'),
                    subtitle: Text(country.currency),
                  ),
                ],
              ),
            ),
            buildWeather(useFahrenheit),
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