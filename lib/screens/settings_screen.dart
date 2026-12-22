
// Ayarlar ekranı: koyu tema, sıcaklık birimi ve uygulama hakkında bilgi kısmı.

// Ayarlar ekranı: koyu tema, sıcaklık birimi ve uygulama hakkında bilgi.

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
    return Scaffold(
      appBar: AppBar(title: const Text('Ayarlar')),
      body: ListView(
        children: [
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode),
            title: const Text('Koyu tema'),
            value: isDarkMode,
            onChanged: onDarkModeChanged, // Tema main.dart'ta değişir
          ),
          ListTile(
            leading: const Icon(Icons.thermostat),
            title: const Text('Sıcaklık birimi'),
            trailing: SegmentedButton<bool>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: false, label: Text('°C')),
                ButtonSegment(value: true, label: Text('°F')),
              ],
              // SegmentedButton seçimi Set olarak ister; tek eleman vardır
              selected: {useFahrenheit},
              onSelectionChanged: (selection) => onUnitChanged(selection.first),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Hakkında'),
            subtitle: const Text('Gezi Defteri – Gezginler'),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'Gezi Defteri',
                applicationVersion: '1.0.0 (Aşama 1)',
                children: const [
                  Text(
                    'Ülke rehberi, başkent hava durumu ve kişisel gezi '
                    'listesi. Bu sürümde sahte veriler kullanılır.',
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
