// Ülke kartı: Ülkeler ve Ara ekranlarında ortak kullanılır.
import 'package:material_ui/material_ui.dart';

import '../models/country.dart';

class CountryCard extends StatelessWidget {
  const CountryCard({super.key, required this.country, required this.onTap});

  final Country country;
  final VoidCallback
  onTap; // Dokununca ne olacağına kartı kullanan ekran karar verir

  // Bayrak resmini gösterir; adres boşsa veya resim yüklenemezse emoji yazar.
  Widget buildFlag() {
    final emoji = Text(country.flag, style: const TextStyle(fontSize: 32));
    if (country.flagUrl.isEmpty) {
      return emoji;
    }
    return Image.network(
      country.flagUrl,
      width: 48,
      height: 32,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) => emoji,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: buildFlag(),
        title: Text(country.name),
        subtitle: Text('${country.capital} • ${country.region}'),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
