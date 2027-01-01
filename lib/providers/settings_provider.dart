// Uygulama ayarlarını tutar: koyu tema ve sıcaklık birimi.
import 'package:material_ui/material_ui.dart'; // ChangeNotifier için gerekli

class SettingsProvider extends ChangeNotifier {
  bool isDarkMode = false;
  bool useFahrenheit = false;

  void setDarkMode(bool value) {
    isDarkMode = value;
    notifyListeners(); // Tema hemen değişsin
  }

  void setUseFahrenheit(bool value) {
    useFahrenheit = value;
    notifyListeners();
  }
}