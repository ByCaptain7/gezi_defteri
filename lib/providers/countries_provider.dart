// Ülke listesini tutar; liste değişince onu dinleyen ekranlara haber verir.
import 'package:material_ui/material_ui.dart'; // ChangeNotifier için gerekli

import '../models/country.dart';
import '../services/api_exception.dart';
import '../services/country_api_service.dart';

class CountriesProvider extends ChangeNotifier {
  final CountryApiService _service = CountryApiService();

  List<Country> countries = [];
  bool isLoading = false;
  String? errorMessage; // Hata yoksa null

  Future<void> loadCountries() async {
    // Liste zaten yüklüyse veya şu an yükleniyorsa tekrar istek atma
    if (countries.isNotEmpty || isLoading) {
      return;
    }

    isLoading = true;
    errorMessage = null;
    notifyListeners(); // Ekran yükleniyor göstergesini çizsin

    try {
      countries = await _service.fetchAllCountries();
    } on ApiException catch (e) {
      errorMessage = e.message;
    } catch (e) {
      // Beklenmeyen bir hata olursa ekran yükleniyor durumunda kalmasın
      errorMessage = 'Beklenmeyen bir hata oluştu.';
    }

    isLoading = false;
    notifyListeners(); // Ekran listeyi veya hata mesajını çizsin
  }

  // "Tekrar Dene" butonu bunu çağırır.
  Future<void> retry() => loadCountries();
}
