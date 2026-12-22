// Ara ekranı: ülkeleri isme ve kıtaya göre süzer.
import 'package:material_ui/material_ui.dart';

import '../models/country.dart';
import '../widgets/country_card.dart';
import '../widgets/empty_state.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    required this.countries,
    required this.onCountryTap,
  });

  final List<Country> countries;
  final void Function(Country country) onCountryTap;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String searchText = '';
  String selectedRegion = 'Tümü';

  // Türkçe İ/I/ı harfleri aramada sorun çıkarmasın diye hepsi i yapılır.
  String simplify(String text) {
    return text
        .replaceAll('İ', 'i')
        .replaceAll('I', 'i')
        .replaceAll('ı', 'i')
        .toLowerCase();
  }

  @override
  Widget build(BuildContext context) {
    // Kıtalar ülke verisinden çıkarılır; Set aynı kıtayı bir kez tutar
    final regions = {
      'Tümü',
      for (final country in widget.countries) country.region,
    };

    // Hem isme hem kıtaya uyan ülkeler
    final results = widget.countries.where((country) {
      final nameMatches = simplify(country.name)
          .contains(simplify(searchText.trim()));
      final regionMatches =
          selectedRegion == 'Tümü' || country.region == selectedRegion;
      return nameMatches && regionMatches;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Ülke Ara')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Ülke adı',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              // Her harfte liste yeniden süzülür (anlık arama)
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),
          ),
          // Kıta filtreleri yana kaydırılabilir
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                for (final region in regions)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(region),
                      selected: selectedRegion == region,
                      onSelected: (_) {
                        setState(() {
                          selectedRegion = region;
                        });
                      },
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? const EmptyState(
                    icon: Icons.search_off,
                    message: 'Aramanıza uygun ülke bulunamadı.',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final country = results[index];
                      return CountryCard(
                        country: country,
                        onTap: () => widget.onCountryTap(country),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
