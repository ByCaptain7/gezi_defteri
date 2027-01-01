// Gezi Listem ekranı: eklenen ülkeler, "gidildi" işareti, not ve silme işlemi gösterir.
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/trip_item.dart';
import '../providers/trip_provider.dart';
import '../widgets/empty_state.dart';
import 'note_form_screen.dart';

class TripListScreen extends StatelessWidget {
  const TripListScreen({super.key});

  // Not formunu açar; kaydetme işini form kendisi yapar.
  void openNoteForm(BuildContext context, TripItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NoteFormScreen(item: item)),
    );
  }

  // Silmeden önce onay sorar; true dönerse kart silinir.
  Future<bool?> confirmDelete(BuildContext context, TripItem item) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Listeden silinsin mi?'),
        content: Text('${item.country.name} gezi listenizden silinecek.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Vazgeç'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sil'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // watch: liste değişince ekran yeniden çizilir
    final tripList = context.watch<TripProvider>().items;

    return Scaffold(
      appBar: AppBar(title: const Text('Gezi Listem')),
      body: tripList.isEmpty
          ? const EmptyState(
              icon: Icons.luggage,
              message:
                  'Gezi listeniz boş.\nÜlke detayından ülke ekleyebilirsiniz.',
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: tripList.length,
              itemBuilder: (context, index) {
                final item = tripList[index];
                return buildTripCard(context, item);
              },
            ),
    );
  }

  Widget buildTripCard(BuildContext context, TripItem item) {
    // read: sadece metot çağırmak için, dinlemez
    final tripProvider = context.read<TripProvider>();

    // Sadece girilmiş bilgiler gösterilir
    final details = [
      if (item.note != null) item.note!,
      if (item.plannedDate != null)
        'Planlanan tarih: ${formatDate(item.plannedDate!)}',
    ];

    return Dismissible(
      key: ValueKey(item.country.code), // Hangi kartın silindiğini ayırt eder
      direction: DismissDirection.endToStart,
      background: Container(
        color: Theme.of(context).colorScheme.errorContainer,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: const Icon(Icons.delete),
      ),
      confirmDismiss: (_) => confirmDelete(context, item),
      onDismissed: (_) => tripProvider.removeTrip(item),
      child: Card(
        child: CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          value: item.visited,
          onChanged: (value) => tripProvider.setVisited(item, value ?? false),
          title: Text('${item.country.flag} ${item.country.name}'),
          subtitle: Text(
            [item.visited ? 'Gidildi' : 'Gidilmedi', ...details].join('\n'),
          ),
          secondary: IconButton(
            icon: const Icon(Icons.edit_note),
            tooltip: 'Not ekle / düzenle',
            onPressed: () => openNoteForm(context, item),
          ),
        ),
      ),
    );
  }
}