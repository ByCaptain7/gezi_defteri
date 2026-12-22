// Not formu: gezi için not ve planlanan tarih girilir.
// İçeriği sonraki commit'lerde eklenecek.
import 'package:material_ui/material_ui.dart';

import '../models/trip_item.dart';

// Formdan Gezi Listem ekranına geri dönen bilgiler.
class NoteResult {
  const NoteResult({required this.note, required this.plannedDate});

  final String note;
  final DateTime? plannedDate;
}

class NoteFormScreen extends StatelessWidget {
  const NoteFormScreen({super.key, required this.item});

  final TripItem item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Gezi Notu')));
  }
}
