// Ara ekranı: ülkeleri isme ve kıtaya göre süzer.
// İçeriği sonraki commit'lerde eklenecek.
import 'package:material_ui/material_ui.dart';

import '../models/country.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({
    super.key,
    required this.countries,
    required this.onCountryTap,
  });

  final List<Country> countries;
  final void Function(Country country) onCountryTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Ülke Ara')));
  }
}
