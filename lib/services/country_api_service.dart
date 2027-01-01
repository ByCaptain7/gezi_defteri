// Ülke servisi: ülke bilgilerini countries.dev API'sinden alır.
import 'dart:async'; // TimeoutException için
import 'dart:convert';
import 'dart:io'; // SocketException için

import 'package:http/http.dart' as http;

import '../models/country.dart';
import 'api_exception.dart';

class CountryApiService {
  static const String baseUrl = 'https://countries.dev';

  // Tüm ülkeleri liste olarak getirir.
  Future<List<Country>> fetchAllCountries() async {
    final List data = await _getJson('/countries');
    return data.map((item) => Country.fromJson(item)).toList();
  }

  // Tek bir ülkeyi koduna göre getirir (ör. TR).
  Future<Country> fetchCountryByCode(String code) async {
    final data = await _getJson('/alpha/$code');
    return Country.fromJson(data);
  }

  // İki istekte de aynı olan kısım: isteği atar, hataları Türkçeye çevirir.
  Future<dynamic> _getJson(String path) async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl$path'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 404) {
        throw const ApiException('Ülke bulunamadı.');
      }
      if (response.statusCode != 200) {
        throw ApiException(
          'Ülke bilgileri alınamadı (hata kodu: ${response.statusCode}).',
        );
      }
      // utf8: ₺ ve ü gibi karakterler bozulmasın diye
      return jsonDecode(utf8.decode(response.bodyBytes));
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
