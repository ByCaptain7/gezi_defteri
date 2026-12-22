// Gezi Listem ekranı: eklenen ülkeler, "gidildi" işareti, not ve silme.
// İçeriği sonraki commit'lerde eklenecek.
import 'package:material_ui/material_ui.dart';

import '../models/trip_item.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Gezi Listem')));
  }
}
