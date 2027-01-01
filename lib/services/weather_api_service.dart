// Hava durumu servisi: hava durumunu Open-Meteo API'sinden alır.
import 'dart:async'; // TimeoutException için
import 'dart:convert';
import 'dart:io'; // SocketException için

import 'package:http/http.dart' as http;

import '../models/weather.dart';
import 'api_exception.dart';

class WeatherApiService {
  // Verilen konumun bugünkü havasını ve sonraki 3 günün tahminini getirir.
  Future<Weather> fetchWeather(double lat, double lon) async {
    // Uri.https, ? işaretinden sonraki parametreleri kendisi ekler
    final url = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': '$lat',
      'longitude': '$lon',
      'current': 'temperature_2m,weather_code',
      'daily': 'temperature_2m_max,temperature_2m_min,weather_code',
      'timezone': 'auto',
      'forecast_days': '4', // Bugün + 3 gün
    });

    try {
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw ApiException(
          'Hava durumu alınamadı (hata kodu: ${response.statusCode}).',
        );
      }
      // utf8: °C gibi karakterler bozulmasın diye
      final data = jsonDecode(utf8.decode(response.bodyBytes));
      return Weather.fromOpenMeteo(data);
    } on SocketException {
      throw const ApiException('İnternet bağlantınızı kontrol edin.');
    } on TimeoutException {
      throw const ApiException('Sunucu yanıt vermedi, lütfen tekrar deneyin.');
    } on FormatException {
      throw const ApiException('Sunucudan gelen veri okunamadı.');
    } on http.ClientException {
      // Bağlantı istek sırasında koparsa http paketi bu hatayı verir
      throw const ApiException('Sunucuya bağlanılamadı.');
    }
  }
}
