// Ülkeler ekranı (başlangıç ekranı): API'den gelen bütün ülkeleri listeler.
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/country.dart';
import '../providers/countries_provider.dart';
import '../widgets/country_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onCountryTap});

  final void Function(Country country) onCountryTap;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // İlk çizim bitince yükle; çizim sırasında notifyListeners hata verir
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<CountriesProvider>().loadCountries();
    });
  }

  // Aşağı çekince listeyi API'den yeniden alır.
  Future<void> refresh() {
    final provider = context.read<CountriesProvider>();
    // loadCountries dolu listede istek atmaz, bu yüzden önce liste boşaltılır
    provider.countries = [];
    return provider.loadCountries();
  }

  @override
  Widget build(BuildContext context) {
    // watch: liste veya yükleme durumu değişince ekran yeniden çizilir
    final provider = context.watch<CountriesProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Gezi Defteri')),
      body: buildBody(provider),
    );
  }

  // Duruma göre yükleniyor, hata, boş veya liste görünümünü gösterir.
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
    if (provider.countries.isEmpty) {
      return const EmptyState(
        icon: Icons.public_off,
        message: 'Gösterilecek ülke bulunamadı.',
      );
    }

    return RefreshIndicator(
      onRefresh: refresh,
      // ListView.builder sadece ekranda görünen kartları oluşturur
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: provider.countries.length,
        itemBuilder: (context, index) {
          final country = provider.countries[index];
          return CountryCard(
            country: country,
            onTap: () => widget.onCountryTap(country),
          );
        },
      ),
    );
  }
}
