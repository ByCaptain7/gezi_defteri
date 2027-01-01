// Ülke modeli: bir ülkenin ekranda gösterilecek bilgilerini tutar.
class Country {
  const Country({
    required this.code,
    required this.name,
    required this.flag,
    required this.capital,
    required this.region,
    required this.population,
    required this.currency,
    this.latitude = 0,
    this.longitude = 0,
    this.flagUrl = '',
  });

  final String
  code; // Ülke kodu (TR gibi); hava durumunu bulmak için kullanılır
  final String name;
  final String flag; // Bayrak emojisi: resim veya internet gerektirmez
  final String capital;
  final String region; // Kıta; Ara ekranındaki filtre bunu kullanır
  final int population;
  final String currency;
  final double latitude; // Enlem: hava durumu isteğinde kullanılır
  final double longitude; // Boylam
  final String flagUrl; // Bayrak resminin (png) adresi; yoksa boş metin

  // API'den gelen JSON'u Country nesnesine çevirir.
  // ?? işareti: alan yoksa (null ise) sağdaki varsayılan değer kullanılır.
  factory Country.fromJson(Map<String, dynamic> json) {
    final List latlng = json['latlng'] ?? [];
    final Map flags = json['flags'] ?? {};
    final hasLocation = latlng.length == 2;

    return Country(
      code: json['alpha2Code'] ?? '',
      name: json['name'] ?? 'Bilinmiyor',
      flag: json['flag'] ?? '',
      capital: json['capital'] ?? 'Bilinmiyor',
      region: translateRegion(json['region'] ?? '', json['subregion'] ?? ''),
      population: json['population'] ?? 0,
      currency: currencyText(json['currencies'] ?? []),
      // API bazen 39, bazen 60.11 gönderir; toDouble ikisini de double yapar
      latitude: hasLocation ? latlng[0].toDouble() : 0,
      longitude: hasLocation ? latlng[1].toDouble() : 0,
      flagUrl: flags['png'] ?? '',
    );
  }

  // Nesneyi, fromJson'ın tekrar okuyabileceği JSON biçimine çevirir.
  Map<String, dynamic> toJson() {
    return {
      'alpha2Code': code,
      'name': name,
      'flag': flag,
      'capital': capital,
      'region': region, // Türkçe yazılır, fromJson Türkçe adı değiştirmez
      'population': population,
      'currencies': [
        {'name': currency},
      ],
      'latlng': [latitude, longitude],
      'flags': {'png': flagUrl},
    };
  }
}

// Kıta adını Türkçeye çevirir.
String translateRegion(String region, String subregion) {
  switch (region) {
    case 'Europe':
      return 'Avrupa';
    case 'Asia':
      return 'Asya';
    case 'Africa':
      return 'Afrika';
    case 'Oceania':
      return 'Okyanusya';
    case 'Americas':
      // API Amerika'yı tek kıta gönderir, ayrımı alt bölgeden yapıyoruz
      return subregion == 'South America' ? 'Güney Amerika' : 'Kuzey Amerika';
    case 'Polar':
    case 'Antarctic':
    case 'Antarctic Ocean':
      return 'Antarktika';
    case '':
      return 'Bilinmiyor';
    default:
      return region; // Zaten Türkçeyse olduğu gibi kalır
  }
}

// İlk para birimini "Turkish lira (₺)" biçiminde yazar.
String currencyText(List currencies) {
  if (currencies.isEmpty) {
    return 'Bilinmiyor';
  }
  final String name = currencies[0]['name'] ?? 'Bilinmiyor';
  final String? symbol = currencies[0]['symbol'];
  return symbol == null ? name : '$name ($symbol)';
}
