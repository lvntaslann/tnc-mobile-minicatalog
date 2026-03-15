# TNC Mobile Project - Proje Yapısı

## 📱 Uygulama Özeti

Basit bir e-commerce katalog uygulaması. Ürün listeleme, detay gösterme, favorilere ekleme ve sepet yönetimi özelliklerine sahiptir.



<h3> Uygulama Figma Görselleri</h2>
<img src="assets/ekranlar.png" alt="Uygulama Tasarımı" width="850" style="display: block; margin: auto;" />

---

## 📁 Proje Klasör Yapısı

```
lib/
├── main.dart                       
├── want_api_config.dart             # API configuration
│
├── core/
│   ├── constants/
│   │   └── app_constants.dart       # Sabitler (mesajlar, padding, border radius)
│   ├── router/
│   │   ├── app_routes.dart          # Route tanımlamaları
│   │   └── navigation_service.dart  # Navigation helper & route generation
│        
│
├── models/
│   ├── product_model.dart           # Product veri modeli
│   └── cart_item_model.dart         # Cart item modeli
│
├── data/
│   ├── product_data.dart            # Lokal JSON veri işlemi
│   └── product_repository.dart      # Veri katmanı
│
├── services/
│   ├── product_services.dart        # API çağrıları
│   ├── cart_provider.dart           # Sepet state management
│   
│
├── pages/
│   ├── discover_page.dart           # Ana sayfa - Ürün listesi
│   ├── product_detail_page.dart     # Ürün detayı
│   ├── cart_page.dart               # Sepet sayfası
│   
│
└── widgets/                         #  Özel widget'lar
```



## Flutter ve dart versiyonları
```
Flutter 3.32.8 • channel stable • https://github.com/flutter/flutter.git
Framework • revision edada7c56e
Engine • revision ef0cd00091
Tools • Dart 3.8.1 • DevTools 2.45.1

Dart SDK version: 3.8.1 (stable) on "windows_x64"
```

##  Projeyi Çalıştırma

Projeyi lokal ortamda çalıştırmak için aşağıdaki adımları takip edin.
 Gerekli ortamların kurulu olması gerekli
 Pubsec.yaml dosyasında geçerli sdk versiyonunuzu kendi versiyonunuz ile değiştirmeyi unutmayın.

```bash
git clone https://github.com/lvntaslann/tnc-mobile-minicatalog
cd tnc-mobile-minicatalog
flutter pub get
flutter devices
flutter run -d <device_id>
```