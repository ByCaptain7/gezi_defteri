// Ayarlar ekranı: koyu tema, sıcaklık birimi ve uygulama hakkında bilgi.
// İçeriği sonraki commit'lerde eklenecek.
import 'package:material_ui/material_ui.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.useFahrenheit,
    required this.onDarkModeChanged,
    required this.onUnitChanged,
  });

  final bool isDarkMode;
  final bool useFahrenheit;
  final void Function(bool value) onDarkModeChanged;
  final void Function(bool value) onUnitChanged;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Ayarlar')));
  }
}
