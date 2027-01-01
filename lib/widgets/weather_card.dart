// Hava durumu kartı: bugünün havasını ve 3 günlük tahmini gösterir.
import 'package:material_ui/material_ui.dart';

import '../models/weather.dart';

class WeatherCard extends StatelessWidget {
  const WeatherCard({
    super.key,
    required this.weather,
    required this.useFahrenheit,
  });

  final Weather weather;
  final bool useFahrenheit;

  // Veriler °C tutulur; kullanıcı °F seçtiyse burada çevrilir.
  String temperatureText(int celsius) {
    if (useFahrenheit) {
      return '${(celsius * 9 / 5 + 32).round()}°F';
    }
    return '$celsius°C';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Koordinat ülkenin merkezidir, başkentin değil
            Text('Ülkenin hava durumu', style: textTheme.titleMedium),
            const SizedBox(height: 12),
            Icon(weather.icon, size: 48),
            Text(
              temperatureText(weather.temperature),
              style: textTheme.headlineMedium,
            ),
            Text(weather.description),
            const Divider(height: 32),
            // 3 günlük tahmin: her gün satırda eşit yer kaplar
            Row(
              children: [
                for (final day in weather.forecast)
                  Expanded(
                    child: Column(
                      children: [
                        Text(day.day, textAlign: TextAlign.center),
                        const SizedBox(height: 4),
                        Icon(day.icon),
                        const SizedBox(height: 4),
                        Text(temperatureText(day.temperature)),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
