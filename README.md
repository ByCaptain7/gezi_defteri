# Gezi Defteri

Mobil Uygulama Geliştirme dersi dönem projesi.

## Amaç

Gezi Defteri; ülkeleri tanımak, hava durumlarını görmek ve gidilmek istenen
ülkeleri kişisel bir listede toplamak için hazırlanan bir Flutter uygulamasıdır.
Kullanıcı bir ülkeyi gezi listesine ekleyebilir, not ve planlanan tarih girebilir,
gittiği ülkeleri işaretleyebilir.

> **Not:** Ülke bilgileri ve hava durumu internetten alınır, bu yüzden uygulama internet
> bağlantısı ister. Henüz kalıcı kayıt yoktur; uygulama kapanınca gezi listesi ve ayarlar
> sıfırlanır.

## Grup: Gezginler

| Üye | GitHub |
|---|---|
| Süleyman Kaptan | ByCaptain7 |
| Doğan Güneşli | guneslii |

## Temel Özellikler

- **Ülkeler:** API'den gelen ülkelerin bayraklı listesi, aşağı çekince yenileme
- **Ülke Detay:** Başkent, bölge, nüfus, para birimi, hava durumu ve 3 günlük tahmin
- **Ara:** İsme göre anlık arama ve kıtaya göre filtre
- **Gezi Listem:** "Gidildi" işareti, kaydırarak ve onaylayarak silme
- **Not Ekle / Düzenle:** Gezi notu ve planlanan tarih
- **Ayarlar:** Koyu tema ve °C / °F seçimi

## Aşama 2'de Yapılanlar

- Sahte veriler kaldırıldı; ülkeler ve hava durumu gerçek API'lerden geliyor.
- API istekleri için servis sınıfları yazıldı, hatalar Türkçe mesaja çevriliyor.
- Modellere JSON dönüşümü (`fromJson`, `toJson`, `fromOpenMeteo`) eklendi.
- Durum yönetimi Provider'a taşındı.
- Yükleniyor, hata ("Tekrar Dene" butonlu) ve boş liste durumları eklendi.
- Ülke kartlarında bayrak resmi gösteriliyor; resim yüklenemezse emoji çıkıyor.
- Android için internet izni eklendi.
- Testler internetsiz çalışıyor; API yanıtları testte taklit ediliyor.

## Teknolojiler

Flutter, Dart, Material 3 (`material_ui` paketi)

**Aşama 2'de eklenen paketler:**

| Paket | Amaç |
|---|---|
| [`http`](https://pub.dev/packages/http) | API istekleri |
| [`provider`](https://pub.dev/packages/provider) | Durum yönetimi |

**Sonraki aşamada planlanan:** `sqflite` (gezi listesini kaydetme) ve
`shared_preferences` (ayarları kaydetme)

## Kullanılan API'ler

İki API de ücretsizdir ve **API anahtarı gerektirmez**.

| | countries.dev | Open-Meteo |
|---|---|---|
| Ne için | Ülke bilgileri | Hava durumu ve tahmin |
| Dokümantasyon | <https://countries.dev> | <https://open-meteo.com/en/docs> |
| Base URL | `https://countries.dev` | `https://api.open-meteo.com` |
| Servis dosyası | `country_api_service.dart` | `weather_api_service.dart` |

**Endpoint'ler:**

| İstek | Açıklama |
|---|---|
| `GET /countries` | Tüm ülkeler (Ülkeler ve Ara ekranları) |
| `GET /alpha/{kod}` | Tek ülke, ör. `/alpha/TR` (serviste hazır, ekranlarda henüz kullanılmıyor) |
| `GET /v1/forecast` | Anlık hava durumu ve sonraki 3 günün tahmini (Ülke Detay ekranı) |

`/v1/forecast` parametreleri: `latitude`, `longitude`,
`current=temperature_2m,weather_code`,
`daily=temperature_2m_max,temperature_2m_min,weather_code`, `timezone=auto`, `forecast_days=4`

Bilinmesi gerekenler:

- Ülke adları API'den İngilizce gelir (ör. "Turkey").
- Koordinatlar başkentin değil ülkenin merkezidir; hava durumu da bu noktaya aittir.
- Bayrak resimlerinin adresi countries.dev yanıtından gelir (`flagcdn.com`).
- Örnek yanıtlar `docs/api_ornekleri/` klasöründedir.

## Provider Yapısı

Provider'lar `main.dart` içinde `MultiProvider` ile tanımlanır.

| Provider | Ne tutar |
|---|---|
| `CountriesProvider` | Ülke listesi, yükleniyor bilgisi ve hata mesajı |
| `TripProvider` | Gezi listesi: ekleme, silme, "gidildi" işareti, not ve tarih |
| `SettingsProvider` | Koyu tema ve sıcaklık birimi (°C / °F) |

Ekranlar değişiklikleri `context.watch` ile dinler, metotları `context.read` ile çağırır.
Hava durumu yalnızca Ülke Detay ekranında gerektiği için Provider'da değil,
o ekranda `FutureBuilder` ile gösterilir.

## Kurulum ve Çalıştırma

Dart 3.14 veya üzerini içeren bir Flutter sürümü gerekir (proje Flutter 3.50.1 ile geliştirildi).

```bash
git clone https://github.com/ByCaptain7/gezi_defteri.git
cd gezi_defteri
flutter pub get
flutter run
```

Cihazda veya emülatörde internet bağlantısı açık olmalıdır.

Kontrol için: `flutter analyze` ve `flutter test`

## Klasör Yapısı

```
lib/
  main.dart   # Provider kayıtları, MaterialApp ve tema
  models/     # Veri sınıfları ve JSON dönüşümleri
  providers/  # Uygulama durumu
  services/   # API istekleri
  screens/    # Ekranlar
  widgets/    # Ortak arayüz parçaları
  utils/      # Hava kodlarını açıklama ve ikona çevirme
docs/
  api_ornekleri/  # Örnek API yanıtları
test/         # Model ve ekran testleri
```

## Yapay Zeka Kullanımı

Geliştirmede yapay zeka (Claude) yardımı alınmıştır. Aşama 2'de ekranların API'ye
bağlanması, testlerin güncellenmesi ve bu README'nin hazırlanmasında kullanılmıştır.
