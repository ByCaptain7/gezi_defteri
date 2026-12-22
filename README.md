# Gezi Defteri

Mobil Uygulama Geliştirme dersi dönem projesi.

## Amaç

Gezi Defteri; ülkeleri tanımak, başkentlerinin hava durumunu görmek ve gidilmek istenen
ülkeleri kişisel bir listede toplamak için hazırlanan bir Flutter uygulamasıdır.
Kullanıcı bir ülkeyi gezi listesine ekleyebilir, not ve planlanan tarih girebilir,
gittiği ülkeleri işaretleyebilir.

> **Not:** Aşama 1'de sahte veri kullanılmıştır. Ülke bilgileri ve hava durumu
> `lib/data/mock_data.dart` dosyasından gelir. Kalıcı kayıt yoktur; uygulama kapanınca
> gezi listesi ve ayarlar sıfırlanır.

## Grup: Gezginler

| Üye | GitHub |
|---|---|
| Süleyman Kaptan | ByCaptain7 |
| Doğan Güneşli | guneslii |

## Temel Özellikler

- **Ülkeler:** Farklı kıtalardan 10 ülkenin listesi
- **Ülke Detay:** Başkent, bölge, nüfus, para birimi, hava durumu ve 3 günlük tahmin
- **Ara:** İsme göre anlık arama ve kıtaya göre filtre
- **Gezi Listem:** "Gidildi" işareti, kaydırarak ve onaylayarak silme
- **Not Ekle / Düzenle:** Gezi notu ve planlanan tarih
- **Ayarlar:** Koyu tema ve °C / °F seçimi

## Teknolojiler

**Aşama 1'de kullanılan:** Flutter, Dart, Material 3 (`material_ui` paketi)

**Sonraki aşamalarda planlanan:**

| Teknoloji | Amaç |
|---|---|
| `http` | API istekleri |
| REST Countries | Gerçek ülke bilgileri |
| Open-Meteo | Gerçek hava durumu |
| `provider` | Durum yönetimi |
| `sqflite` | Gezi listesini kalıcı kaydetme |
| `shared_preferences` | Ayarları kalıcı kaydetme |

## Kurulum ve Çalıştırma

Dart 3.14 veya üzerini içeren bir Flutter sürümü gerekir (proje Flutter 3.50.1 ile geliştirildi).

```bash
git clone https://github.com/ByCaptain7/gezi_defteri.git
cd gezi_defteri
flutter pub get
flutter run
```

Kontrol için: `flutter analyze` ve `flutter test`

## Klasör Yapısı

```
lib/
  main.dart   # MaterialApp, tema ve uygulama durumu
  models/     # Veri sınıfları
  data/       # Sahte veriler
  screens/    # Ekranlar
  widgets/    # Ortak arayüz parçaları
test/         # Ekran testleri
```

## Yapay Zeka Kullanımı

Geliştirmede yapay zeka (Claude) yardımı alınmıştır.
