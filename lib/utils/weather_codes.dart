// Open-Meteo'nun gönderdiği WMO hava kodlarını Türkçe açıklamaya ve ikona çevirir.
// Kod listesi: https://open-meteo.com/en/docs
import 'package:material_ui/material_ui.dart'; // Icons için gerekli

String weatherDescription(int code) {
  switch (code) {
    case 0:
      return 'Açık';
    case 1:
      return 'Az bulutlu';
    case 2:
      return 'Parçalı bulutlu';
    case 3:
      return 'Bulutlu';
    case 45:
    case 48:
      return 'Sisli';
    case 51:
    case 53:
    case 55:
      return 'Çiseleyen yağmur';
    case 56:
    case 57:
    case 66:
    case 67:
      return 'Dondurucu yağmur';
    case 61:
    case 63:
    case 65:
      return 'Yağmurlu';
    case 71:
    case 73:
    case 75:
    case 77:
      return 'Karlı';
    case 80:
    case 81:
    case 82:
      return 'Sağanak yağışlı';
    case 85:
    case 86:
      return 'Kar sağanağı';
    case 95:
      return 'Fırtınalı';
    case 96:
    case 99:
      return 'Dolulu fırtına';
    default:
      return 'Bilinmiyor'; // Listede olmayan kod
  }
}

IconData weatherIcon(int code) {
  switch (code) {
    case 0:
    case 1:
      return Icons.sunny;
    case 2:
    case 3:
      return Icons.cloud;
    case 45:
    case 48:
      return Icons.foggy;
    case 51:
    case 53:
    case 55:
    case 56:
    case 57:
    case 61:
    case 63:
    case 65:
    case 66:
    case 67:
    case 80:
    case 81:
    case 82:
      return Icons.water_drop;
    case 71:
    case 73:
    case 75:
    case 77:
    case 85:
    case 86:
      return Icons.ac_unit;
    case 95:
    case 96:
    case 99:
      return Icons.thunderstorm;
    default:
      return Icons.help_outline;
  }
}
