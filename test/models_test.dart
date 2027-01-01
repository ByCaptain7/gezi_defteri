// Model testleri: docs/api_ornekleri içindeki gerçek API yanıtlarını kullanır.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gezi_defteri/models/country.dart';
import 'package:gezi_defteri/models/weather.dart';
import 'package:material_ui/material_ui.dart';

// Örnek JSON dosyasını okur.
dynamic readJson(String fileName) {
  return jsonDecode(File('docs/api_ornekleri/$fileName').readAsStringSync());
}

void main() {
  group('Country.fromJson', () {
    test('Türkiye yanıtını doğru okur', () {
      final country = Country.fromJson(readJson('alpha_TR.json'));

      expect(country.code, 'TR');
      expect(country.name, 'Turkey');
      expect(country.flag, '🇹🇷');
      expect(country.capital, 'Ankara');
      expect(country.region, 'Asya');
      expect(country.population, 84339067);
      expect(country.currency, 'Turkish lira (₺)');
      expect(country.latitude, 39);
      expect(country.longitude, 35);
      expect(country.flagUrl, 'https://flagcdn.com/w320/tr.png');
    });

    test('Ülke listesini okur', () {
      final List data = readJson('countries_ilk3.json');
      final countries = data.map((item) => Country.fromJson(item)).toList();

      expect(countries.length, 3);
      expect(countries.first.code, 'AF');
    });

    test('Eksik alanlarda varsayılan değer kullanır', () {
      final country = Country.fromJson({'name': 'Deneme', 'capital': null});

      expect(country.name, 'Deneme');
      expect(country.capital, 'Bilinmiyor');
      expect(country.region, 'Bilinmiyor');
      expect(country.currency, 'Bilinmiyor');
      expect(country.population, 0);
      expect(country.latitude, 0);
      expect(country.flagUrl, '');
    });

    test('Amerika kıtası ikiye ayrılır', () {
      expect(translateRegion('Americas', 'South America'), 'Güney Amerika');
      expect(translateRegion('Americas', 'Caribbean'), 'Kuzey Amerika');
    });

    test('toJson ile yazılan ülke aynı şekilde geri okunur', () {
      final country = Country.fromJson(readJson('alpha_TR.json'));
      final copy = Country.fromJson(country.toJson());

      expect(copy.toJson(), country.toJson());
      expect(copy.region, 'Asya');
      expect(copy.currency, 'Turkish lira (₺)');
    });
  });

  group('Weather.fromOpenMeteo', () {
    test('Bugünün havasını ve 3 günlük tahmini okur', () {
      final weather = Weather.fromOpenMeteo(readJson('open_meteo_TR.json'));

      expect(weather.temperature, 7); // 6.9 yuvarlanır
      expect(weather.description, 'Az bulutlu'); // Kod 1
      expect(weather.icon, Icons.sunny);

      // Bugün tahmin listesinde olmamalı
      expect(weather.forecast.length, 3);
      expect(weather.forecast.first.day, 'Yarın');
      expect(weather.forecast.first.temperature, 8); // 8.1
      expect(weather.forecast.first.minTemperature, -1); // -1.4
      expect(weather.forecast.last.day, '3 gün sonra');
      expect(weather.forecast.last.temperature, 10); // 9.6
    });

    test('Veri eksikse hata verir', () {
      expect(() => Weather.fromOpenMeteo({}), throwsFormatException);
    });
  });
}
