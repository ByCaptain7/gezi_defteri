// Hava durumu modelleri: bugünün havası ve günlük tahmin.
import 'package:material_ui/material_ui.dart'; // IconData için gerekli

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
}

// Tahmin listesindeki tek bir gün.
class DailyForecast {
  const DailyForecast({
    required this.day,
    required this.temperature,
    required this.icon,
  });

  final String day;
  final int temperature; // °C
  final IconData icon;
}
