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
  });

  final String
  code; // Ülke kodu (TR gibi); hava durumunu bulmak için kullanılır
  final String name;
  final String flag; // Bayrak emojisi: resim veya internet gerektirmez
  final String capital;
  final String region; // Kıta; Ara ekranındaki filtre bunu kullanır
  final int population;
  final String currency;
}
