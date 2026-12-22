
// Boş durum: Liste boşken veya sonuç bulunamayınca ikon ve mesaj gösterir.

// Boş durum: liste boşken veya sonuç bulunamayınca ikon ve mesaj gösterir.

import 'package:material_ui/material_ui.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      // Klavye açılınca yer daralırsa taşma olmasın diye kaydırılabilir
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(icon, size: 64, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
