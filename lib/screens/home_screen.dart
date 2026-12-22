// Ülkeler ekranı (başlangıç ekranı): bütün ülkeleri listeler.
// İçeriği sonraki commit'lerde eklenecek.
import 'package:material_ui/material_ui.dart';

import '../models/country.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.countries,
    required this.onCountryTap,
  });

  final List<Country> countries;
  final void Function(Country country) onCountryTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Gezi Defteri')));
  }
}
