// Ayarlar ekranı: koyu tema, sıcaklık birimi ve uygulama hakkında bilgi kısmı.
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // watch: ayar değişince anahtar ve butonlar güncellenir
    final settings = context.watch<SettingsProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Ayarlar')),
      body: ListView(
        children: [
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode),
            title: const Text('Koyu tema'),
            value: settings.isDarkMode,
            onChanged: settings.setDarkMode,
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
              selected: {settings.useFahrenheit},
              onSelectionChanged: (selection) =>
                  settings.setUseFahrenheit(selection.first),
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
                applicationVersion: '1.0.0 (Aşama 2)',
                children: const [
                  Text(
                    'Ülke rehberi, hava durumu ve kişisel gezi listesi. '
                    'Veriler countries.dev ve Open-Meteo\'dan alınır.',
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