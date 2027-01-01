# API örnek yanıtları

Yanıtlar 01.01.2027 tarihinde `curl` ile alındı, okunması kolay olsun diye girintilendi.

| Dosya | İstek |
| --- | --- |
| `countries_ilk3.json` | `GET https://countries.dev/countries` (250 ülkenin ilk 3'ü) |
| `alpha_TR.json` | `GET https://countries.dev/alpha/TR` |
| `open_meteo_TR.json` | `GET https://api.open-meteo.com/v1/forecast?latitude=39&longitude=35&current=temperature_2m,weather_code&daily=temperature_2m_max,temperature_2m_min,weather_code&timezone=auto&forecast_days=4` |

## countries.dev hakkında notlar

- `/name/{isim}` çalışıyor (ör. `/name/united`); İngilizce ada göre liste döner.
- `/region/{kıta}` çalışıyor (ör. `/region/asia`, `/region/americas`).
- Bu iki uç nokta uygulamada kullanılmıyor, çünkü tüm ülkeler tek istekle geliyor.
- Kayıt bulunamazsa 404 koduyla düz metin döner (ör. `Country not found`).
- `capital`, `latlng` ve `currencies` bazı ülkelerde yok.
- Amerika kıtası tek parça gelir (`Americas`); Kuzey/Güney ayrımı `subregion` alanından yapılır.
- `latlng` başkentin değil, ülkenin yaklaşık orta noktasının koordinatıdır.
- Ülke adları İngilizcedir; `translations` içinde Türkçe yoktur.
