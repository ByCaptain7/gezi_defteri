// Gezi listesindeki bir kayıt: ülke ve kullanıcının eklediği bilgiler.
import 'country.dart';

class TripItem {
  TripItem({
    required this.country,
    this.visited = false,
    this.note,
    this.plannedDate,
  });

  final Country country;

  // Bu alanlar final değil, çünkü kullanıcı bunları sonradan değiştirebilir.
  bool visited;
  String? note; // Not yazılmadıysa null
  DateTime? plannedDate; // Tarih seçilmediyse null
}

// Tarihi gg.aa.yyyy biçiminde yazar (ör. 05.07.2027).
String formatDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day.$month.${date.year}';
}
