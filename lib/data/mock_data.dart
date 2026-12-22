// Sahte (mock) veriler: Aşama 1'de API olmadığı için bilgiler buradan gelir.
// Nüfuslar yaklaşıktır, hava durumu değerleri uydurmadır.
import 'package:material_ui/material_ui.dart'; // Icons için gerekli

import '../models/country.dart';
import '../models/weather.dart';

// Farklı kıtalardan 10 ülke.
const List<Country> mockCountries = [
  Country(
    code: 'TR',
    name: 'Türkiye',
    flag: '🇹🇷',
    capital: 'Ankara',
    region: 'Asya',
    population: 86000000,
    currency: 'Türk lirası (₺)',
  ),
  Country(
    code: 'JP',
    name: 'Japonya',
    flag: '🇯🇵',
    capital: 'Tokyo',
    region: 'Asya',
    population: 124000000,
    currency: 'Japon yeni (¥)',
  ),
  Country(
    code: 'IT',
    name: 'İtalya',
    flag: '🇮🇹',
    capital: 'Roma',
    region: 'Avrupa',
    population: 59000000,
    currency: 'Euro (€)',
  ),
  Country(
    code: 'FR',
    name: 'Fransa',
    flag: '🇫🇷',
    capital: 'Paris',
    region: 'Avrupa',
    population: 68000000,
    currency: 'Euro (€)',
  ),
  Country(
    code: 'EG',
    name: 'Mısır',
    flag: '🇪🇬',
    capital: 'Kahire',
    region: 'Afrika',
    population: 116000000,
    currency: 'Mısır lirası (E£)',
  ),
  Country(
    code: 'KE',
    name: 'Kenya',
    flag: '🇰🇪',
    capital: 'Nairobi',
    region: 'Afrika',
    population: 56000000,
    currency: 'Kenya şilini (KSh)',
  ),
  Country(
    code: 'US',
    name: 'Amerika Birleşik Devletleri',
    flag: '🇺🇸',
    capital: 'Washington, D.C.',
    region: 'Kuzey Amerika',
    population: 340000000,
    currency: 'ABD doları (\$)',
  ),
  Country(
    code: 'BR',
    name: 'Brezilya',
    flag: '🇧🇷',
    capital: 'Brasília',
    region: 'Güney Amerika',
    population: 212000000,
    currency: 'Brezilya reali (R\$)',
  ),
  Country(
    code: 'AR',
    name: 'Arjantin',
    flag: '🇦🇷',
    capital: 'Buenos Aires',
    region: 'Güney Amerika',
    population: 46000000,
    currency: 'Arjantin pesosu (\$)',
  ),
  Country(
    code: 'AU',
    name: 'Avustralya',
    flag: '🇦🇺',
    capital: 'Canberra',
    region: 'Okyanusya',
    population: 27000000,
    currency: 'Avustralya doları (A\$)',
  ),
];

// Başkentlerin hava durumu. Anahtar ülke kodudur: mockWeather['TR'] → Ankara.
const Map<String, Weather> mockWeather = {
  'TR': Weather(
    temperature: 3,
    description: 'Bulutlu',
    icon: Icons.cloud,
    forecast: [
      DailyForecast(day: 'Yarın', temperature: 4, icon: Icons.cloud),
      DailyForecast(day: '2 gün sonra', temperature: 2, icon: Icons.ac_unit),
      DailyForecast(day: '3 gün sonra', temperature: 5, icon: Icons.sunny),
    ],
  ),
  'JP': Weather(
    temperature: 9,
    description: 'Güneşli',
    icon: Icons.sunny,
    forecast: [
      DailyForecast(day: 'Yarın', temperature: 10, icon: Icons.sunny),
      DailyForecast(day: '2 gün sonra', temperature: 8, icon: Icons.cloud),
      DailyForecast(day: '3 gün sonra', temperature: 9, icon: Icons.water_drop),
    ],
  ),
  'IT': Weather(
    temperature: 12,
    description: 'Yağmurlu',
    icon: Icons.water_drop,
    forecast: [
      DailyForecast(day: 'Yarın', temperature: 11, icon: Icons.water_drop),
      DailyForecast(day: '2 gün sonra', temperature: 13, icon: Icons.cloud),
      DailyForecast(day: '3 gün sonra', temperature: 14, icon: Icons.sunny),
    ],
  ),
  'FR': Weather(
    temperature: 6,
    description: 'Bulutlu',
    icon: Icons.cloud,
    forecast: [
      DailyForecast(day: 'Yarın', temperature: 7, icon: Icons.water_drop),
      DailyForecast(day: '2 gün sonra', temperature: 5, icon: Icons.cloud),
      DailyForecast(day: '3 gün sonra', temperature: 6, icon: Icons.cloud),
    ],
  ),
  'EG': Weather(
    temperature: 20,
    description: 'Güneşli',
    icon: Icons.sunny,
    forecast: [
      DailyForecast(day: 'Yarın', temperature: 21, icon: Icons.sunny),
      DailyForecast(day: '2 gün sonra', temperature: 19, icon: Icons.sunny),
      DailyForecast(day: '3 gün sonra', temperature: 20, icon: Icons.cloud),
    ],
  ),
  'KE': Weather(
    temperature: 24,
    description: 'Güneşli',
    icon: Icons.sunny,
    forecast: [
      DailyForecast(day: 'Yarın', temperature: 25, icon: Icons.sunny),
      DailyForecast(
        day: '2 gün sonra',
        temperature: 23,
        icon: Icons.water_drop,
      ),
      DailyForecast(day: '3 gün sonra', temperature: 24, icon: Icons.cloud),
    ],
  ),
  'US': Weather(
    temperature: 4,
    description: 'Karlı',
    icon: Icons.ac_unit,
    forecast: [
      DailyForecast(day: 'Yarın', temperature: 2, icon: Icons.ac_unit),
      DailyForecast(day: '2 gün sonra', temperature: 5, icon: Icons.cloud),
      DailyForecast(day: '3 gün sonra', temperature: 7, icon: Icons.sunny),
    ],
  ),
  'BR': Weather(
    temperature: 27,
    description: 'Fırtınalı',
    icon: Icons.thunderstorm,
    forecast: [
      DailyForecast(day: 'Yarın', temperature: 26, icon: Icons.thunderstorm),
      DailyForecast(
        day: '2 gün sonra',
        temperature: 28,
        icon: Icons.water_drop,
      ),
      DailyForecast(day: '3 gün sonra', temperature: 29, icon: Icons.sunny),
    ],
  ),
  'AR': Weather(
    temperature: 29,
    description: 'Güneşli',
    icon: Icons.sunny,
    forecast: [
      DailyForecast(day: 'Yarın', temperature: 30, icon: Icons.sunny),
      DailyForecast(day: '2 gün sonra', temperature: 28, icon: Icons.cloud),
      DailyForecast(
        day: '3 gün sonra',
        temperature: 26,
        icon: Icons.thunderstorm,
      ),
    ],
  ),
  'AU': Weather(
    temperature: 26,
    description: 'Güneşli',
    icon: Icons.sunny,
    forecast: [
      DailyForecast(day: 'Yarın', temperature: 28, icon: Icons.sunny),
      DailyForecast(day: '2 gün sonra', temperature: 27, icon: Icons.sunny),
      DailyForecast(
        day: '3 gün sonra',
        temperature: 24,
        icon: Icons.water_drop,
      ),
    ],
  ),
};
