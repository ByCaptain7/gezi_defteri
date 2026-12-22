// Not formu: Gezi için not ve planlanan tarih girilir.

import 'package:material_ui/material_ui.dart';

import '../models/trip_item.dart';

// Formdan Gezi Listem ekranına geri dönen bilgiler.
class NoteResult {
  const NoteResult({required this.note, required this.plannedDate});

  final String note;
  final DateTime? plannedDate;
}

class NoteFormScreen extends StatefulWidget {
  const NoteFormScreen({super.key, required this.item});

  final TripItem item;

  @override
  State<NoteFormScreen> createState() => _NoteFormScreenState();
}

class _NoteFormScreenState extends State<NoteFormScreen> {
  final formKey = GlobalKey<FormState>(); // validator'ları çalıştırmak için
  final noteController = TextEditingController();
  DateTime? plannedDate;

  @override
  void initState() {
    super.initState();
    // Daha önce not yazıldıysa form dolu açılır (düzenleme)
    noteController.text = widget.item.note ?? '';
    plannedDate = widget.item.plannedDate;
  }

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: plannedDate ?? now,
      firstDate: DateTime(2020),
      lastDate: DateTime(now.year + 10),
    );
    // Takvim iptal edilirse null gelir
    if (selected != null) {
      setState(() {
        plannedDate = selected;
      });
    }
  }

  void clearDate() {
    // Seçilen planlanan tarihi temizler
    setState(() {
      plannedDate = null;
    });
  }

  void save() {
    // Not boşsa hata gösterilir ve ekran kapanmaz
    if (formKey.currentState!.validate()) {
      Navigator.pop(
        context,
        NoteResult(note: noteController.text.trim(), plannedDate: plannedDate),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.item.country.name} Notu')),
      body: SafeArea(
        child: Form(
          key: formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                controller: noteController,
                maxLines: 4,
                maxLength: 300,
                decoration: const InputDecoration(
                  labelText: 'Notunuz',
                  hintText: 'Örn: Gezilecek yerler, yemek önerileri...',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Not boş olamaz';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: pickDate,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  plannedDate == null
                      ? 'Planlanan tarih seç'
                      : 'Tarih: ${formatDate(plannedDate!)}',
                ),
              ),
              if (plannedDate != null) ...[
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: clearDate,
                  icon: const Icon(Icons.clear),
                  label: const Text('Tarihi temizle'),
                ),
              ],
              const SizedBox(height: 16),
              FilledButton(onPressed: save, child: const Text('Kaydet')),
            ],
          ),
        ),
      ),
    );
  }
}
