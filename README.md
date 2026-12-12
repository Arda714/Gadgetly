# Gadgetly

Flutter ile geliştirilmiş basit bir **mini katalog uygulaması**. Ürünleri
GridView ile listeler, arama yapmayı sağlar, ürün detayını gösterir, sepet
simülasyonu içerir ve verilen siparişleri "Siparişlerim" ekranında listeler.
Ürün verileri yerel bir JSON dosyasından (`assets/products.json`) okunur.

> Bu proje bir Flutter eğitimi kapsamında geliştirilmiştir. Gerçek bir
> e-ticaret altyapısını temsil etmez.

## Özellikler

- **Ana sayfa:** "Discover" başlığı, arama kutusu, banner ve GridView ile ürün kartları
- **Arama:** Yazdıkça ürün listesini ada göre filtreler
- **Ürün detay sayfası:** Görsel, ad, fiyat, açıklama ve özellikler (Route Arguments ile veri taşıma)
- **Named Routes:** `/`, `/detail`, `/cart`, `/orders`
- **Sepet:** Ürün ekleme/çıkarma, toplam tutar, boş sepet durumu ve Checkout simülasyonu
- **Siparişlerim:** Checkout sonrası siparişler tarih, tutar ve ürünleriyle listelenir
  (uygulama açıkken bellekte tutulur, kalıcı depolama yoktur)
- **State yönetimi:** `setState` ile basit state güncelleme
- **Veri modelleri:** `Product` (`fromJson` / `toJson`) ve `Order`
- **Asset yönetimi:** Görseller ve JSON dosyası `assets/` klasöründe

## Kullanılan Flutter sürümü

| Araç    | Sürüm           |
| ------- | --------------- |
| Flutter | 3.44.4 (stable) |
| Dart    | 3.12.2          |

Ekstra paket kullanılmamıştır, yalnızca Flutter'ın `material.dart` kütüphanesi vardır.

## Çalıştırma adımları

1. Flutter SDK'nın kurulu olduğundan emin olun:
   ```bash
   flutter doctor
   ```
2. Projeyi klonlayın:
   ```bash
   git clone https://github.com/Arda714/gadgetly.git
   cd gadgetly
   ```
3. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
4. Bir Android emülatörü başlatın ya da fiziksel cihaz bağlayın, ardından çalıştırın:
   ```bash
   flutter run
   ```

Debug bağlantısı sorun çıkarırsa release modunda çalıştırılabilir:

```bash
flutter run --release
```

Telefona kurmak için APK oluşturulabilir:

```bash
flutter build apk --release
```

## Klasör yapısı

```
gadgetly/
 ├─ assets/
 │   ├─ images/               # Ürün görselleri ve banner
 │   └─ products.json         # Ürün verileri
 ├─ lib/
 │   ├─ main.dart             # Uygulama girişi, tema ve named routes
 │   ├─ data/
 │   │   └─ cart.dart         # Sepet ve sipariş listeleri (simülasyon)
 │   ├─ models/
 │   │   ├─ product.dart      # Product modeli
 │   │   └─ order.dart        # Order modeli
 │   ├─ screens/
 │   │   ├─ home_screen.dart
 │   │   ├─ product_detail_screen.dart
 │   │   ├─ cart_screen.dart
 │   │   └─ orders_screen.dart
 │   └─ widgets/
 │       └─ product_card.dart
 ├─ screenshots/              # README ekran görüntüleri
 └─ pubspec.yaml
```

## Ekran görüntüleri

| Ana sayfa                          | Ürün detayı                            |
| ---------------------------------- | -------------------------------------- |
| ![Ana sayfa](screenshots/home.png) | ![Ürün detayı](screenshots/detail.png) |

| Sepet                          | Boş sepet                                |
| ------------------------------ | ---------------------------------------- |
| ![Sepet](screenshots/cart.png) | ![Boş sepet](screenshots/empty_cart.png) |

| Siparişlerim                            |
| --------------------------------------- |
| ![Siparişlerim](screenshots/orders.png) |

## Eğitim kapsamında kullanılan konular

- Stateless ve Stateful widget mantığı
- Row, Column, Container, Card, ListTile, Padding, Expanded
- `Navigator.push` / `pop`, Named Routes, Route Arguments
- JSON okuma (`rootBundle`) ve model sınıfları (`fromJson` / `toJson`)
- `GridView.builder`, `ListView.separated` ve `ExpansionTile`
- `Image.asset` ve asset yönetimi
- Basit arama/filtreleme ve `setState`

## Notlar

- Ürün verileri ve görseller eğitim ve demo amaçlıdır.
- Ürün görselleri `dummyjson.com` demo API'sinden alınmıştır.
- Sepet, Checkout ve sipariş geçmişi birer simülasyondur, gerçek ödeme işlemi yapılmaz.
  Siparişler uygulama kapandığında silinir.
