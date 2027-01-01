// Hava durumu modelleri: bugünün havası ve günlük tahmin.
import 'package:material_ui/material_ui.dart'; // IconData için gerekli

import '../utils/weather_codes.dart';

// Bugünün hava durumu ve sonraki 3 günün tahmini.
class Weather {
  const Weather({
    required this.temperature,
    required this.description,
    required this.icon,
    required this.forecast,
  });

  final int temperature; // Her zaman °C tutulur, °F ekranda hesaplanır
  final String description;
  final IconData icon;
  final List<DailyForecast> forecast;

  // Open-Meteo'dan gelen JSON'u Weather nesnesine çevirir.
  factory Weather.fromOpenMeteo(Map<String, dynamic> json) {
    final current = json['current'];
    final daily = json['daily'];
    // Yanlış bir sıcaklık göstermektense hata veriyoruz
    if (current == null || daily == null) {
      throw const FormatException('Hava durumu verisi eksik');
    }

    // daily içindeki listelerde 0. sıra bugündür, tahmin 1'den (yarın) başlar
    final List maxTemperatures = daily['temperature_2m_max'];
    final List minTemperatures = daily['temperature_2m_min'];
    final List codes = daily['weather_code'];
    final forecast = <DailyForecast>[];
    for (int i = 1; i < codes.length; i++) {
      forecast.add(
        DailyForecast(
          day: i == 1 ? 'Yarın' : '$i gün sonra',
          temperature: maxTemperatures[i].round(),
          minTemperature: minTemperatures[i].round(),
          icon: weatherIcon(codes[i]),
        ),
      );
    }

    return Weather(
      temperature: current['temperature_2m'].round(), // 6.9 → 7
      description: weatherDescription(current['weather_code']),
      icon: weatherIcon(current['weather_code']),
      forecast: forecast,
    );
  }
}

// Tahmin listesindeki tek bir gün.
class DailyForecast {
  const DailyForecast({
    required this.day,
    required this.temperature,
    required this.icon,
    this.minTemperature,
  });

  final String day;
  final int temperature; // °C, günün en yüksek sıcaklığı
  final IconData icon;
  final int? minTemperature; // °C, günün en düşüğü; sahte verilerde yok (null)
}
