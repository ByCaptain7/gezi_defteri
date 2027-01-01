// Ara ekranı: API'den gelen ülkeleri isme ve kıtaya göre süzer.
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/country.dart';
import '../providers/countries_provider.dart';
import '../widgets/country_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.countries, required this.onCountryTap});

  // Kullanılmıyor; main_shell.dart değişmeden derlensin diye duruyor
  final List<Country>? countries;
  final void Function(Country country) onCountryTap;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String searchText = '';
  String selectedRegion = 'Tümü';

  @override
  void initState() {
    super.initState();
    // İlk çizim bitince yükle; çizim sırasında notifyListeners hata verir
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<CountriesProvider>().loadCountries();
    });
  }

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
    // watch: liste veya yükleme durumu değişince ekran yeniden çizilir
    final provider = context.watch<CountriesProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Ülke Ara')),
      body: buildBody(provider),
    );
  }

  // Duruma göre yükleniyor, hata veya arama ekranını gösterir.
  Widget buildBody(CountriesProvider provider) {
    if (provider.isLoading) {
      return const LoadingView();
    }
    if (provider.errorMessage != null) {
      return ErrorView(
        message: provider.errorMessage!,
        onRetry: provider.retry,
      );
    }

    // Kıtalar ülke verisinden çıkarılır; Set aynı kıtayı bir kez tutar
    final regions = {
      'Tümü',
      for (final country in provider.countries) country.region,
    };

    // Hem isme hem kıtaya uyan ülkeler
    final results = provider.countries.where((country) {
      final nameMatches = simplify(country.name)
          .contains(simplify(searchText.trim()));
      final regionMatches =
          selectedRegion == 'Tümü' || country.region == selectedRegion;
      return nameMatches && regionMatches;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextFormField(
            initialValue: searchText, // Yazılan metin kaybolmasın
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
    );
  }
}