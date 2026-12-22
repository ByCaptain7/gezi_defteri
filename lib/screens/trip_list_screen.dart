
// Gezi Listem ekranı: eklenen ülkeler, "gidildi" işareti, not ve silme işlemi gösterir.

// Gezi Listem ekranı: eklenen ülkeler, "gidildi" işareti, not ve silme.

import 'package:material_ui/material_ui.dart';

import '../models/trip_item.dart';
import '../widgets/empty_state.dart';
import 'note_form_screen.dart';

class TripListScreen extends StatelessWidget {
  const TripListScreen({
    super.key,
    required this.tripList,
    required this.onRemoveTrip,
    required this.onVisitedChanged,
    required this.onNoteSaved,
  });

  final List<TripItem> tripList;
  final void Function(TripItem item) onRemoveTrip;
  final void Function(TripItem item, bool visited) onVisitedChanged;
  final void Function(TripItem item, String note, DateTime? plannedDate)
  onNoteSaved;

  // Not formunu açar ve formdan dönen sonucu bekler.
  Future<void> openNoteForm(BuildContext context, TripItem item) async {
    final result = await Navigator.push<NoteResult>(
      context,
      MaterialPageRoute(builder: (context) => NoteFormScreen(item: item)),
    );
    // Kaydetmeden geri dönülürse sonuç null olur, bir şey değişmez
    if (result != null) {
      onNoteSaved(item, result.note, result.plannedDate);
    }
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
      onDismissed: (_) => onRemoveTrip(item),
      child: Card(
        child: CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          value: item.visited,
          onChanged: (value) => onVisitedChanged(item, value ?? false),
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
