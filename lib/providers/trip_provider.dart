// Gezi listesini tutar; liste değişince onu dinleyen ekranlara haber verir.
import 'package:material_ui/material_ui.dart'; // ChangeNotifier için gerekli

import '../models/country.dart';
import '../models/trip_item.dart';

class TripProvider extends ChangeNotifier {
  final List<TripItem> items = [];

  // Bu kodlu ülke listede var mı?
  bool isInTrip(String code) {
    return items.any((item) => item.country.code == code);
  }

  // Ülke listede yoksa ekler, varsa çıkarır.
  void toggleTrip(Country country) {
    if (isInTrip(country.code)) {
      items.removeWhere((item) => item.country.code == country.code);
    } else {
      items.add(TripItem(country: country));
    }
    notifyListeners(); // Dinleyen ekranlar yeniden çizilir
  }

  void removeTrip(TripItem item) {
    items.remove(item);
    notifyListeners();
  }

  void setVisited(TripItem item, bool value) {
    item.visited = value;
    notifyListeners();
  }

  void saveNote(TripItem item, String note, DateTime? date) {
    item.note = note;
    item.plannedDate = date;
    notifyListeners();
  }
}