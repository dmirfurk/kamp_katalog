# Kamp Katalog

Kamp ve outdoor ürünleri için Flutter ile yazılmış basit bir mini katalog uygulaması. Ürünler listelenir, kategoriye göre filtrelenip aranabilir, ürün detayına girilip sepete eklenebilir.

**GitHub:** https://github.com/dmirfurk/kamp_katalog

## Özellikler

- Ana sayfa: arama, banner, kategori filtresi ve `GridView` ile ürün kartları
- Ürün detayı: ürün, Named Route ile argüman olarak gönderiliyor
- Sepet: ekleme / çıkarma, toplam tutar ve boş sepet ekranı (simülasyon)
- Ürün verisi `assets/data/products.json` dosyasından okunuyor, model sınıfında `fromJson` / `toJson` var
- Ekstra paket yok, sadece `material.dart`

## Kullanılan sürümler

- Flutter 3.44.6 (stable)
- Dart 3.12.2

## Çalıştırma

```bash
git clone https://github.com/dmirfurk/kamp_katalog.git
cd kamp_katalog
flutter pub get
flutter run
```

Çalıştırmadan önce bir Android emülatörü açık olmalı ya da telefon USB ile bağlı olmalı.

## Klasör yapısı

```
lib/
  main.dart            -> tema ve route tanımları
  models/product.dart  -> ürün modeli
  data/                -> JSON okuma ve sepet
  screens/             -> ana sayfa, detay, sepet
  widgets/             -> ürün kartı
  utils/format.dart    -> fiyat formatı
assets/
  data/products.json
  images/
```

## Ekran görüntüleri

| Ana sayfa | Ürün detayı | Sepet |
|---|---|---|
| ![](screenshots/01-ana-sayfa.png) | ![](screenshots/02-urun-detayi.png) | ![](screenshots/03-sepet.png) |

| Boş sepet | Arama |
|---|---|
| ![](screenshots/04-bos-sepet.png) | ![](screenshots/05-arama.png) |

## Görseller

Ürün ve banner fotoğrafları [Unsplash](https://unsplash.com) üzerinden alınmıştır (Unsplash Lisansı).
