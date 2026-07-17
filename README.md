# Mini Katalog Uygulaması - NovaStore

Bu proje, Flutter haftalık eğitimi kapsamında geliştirilmiş temel seviye bir mobil/web katalog uygulaması simülasyonudur. Widget yapısı, sayfalar arası navigasyon, argüman taşıma ve GridView kart tasarımı pratiklerini içerir.

## Proje Özellikleri
- **Discover (Keşfet) Ekranı:** Üst arama çubuğu, kampanya banner'ı ve yan yana 2'li GridView ürün kartları listesi.
- **Ürün Detay Ekranı:** Ürüne ait büyük görsel, açıklama (Description) ve teknik özellikler (Specifications).
- **Sepet Simülasyonu:** Sepete ürün ekleme, sepet listesinden ürün çıkarma, dolu ve boş sepet durumlarının simüle edilmesi.

## Kullanılan Teknolojiler & Sürüm Bilgisi
- **Flutter SDK:** ^3.x.x (Güncel kararlı sürüm)
- **Dart SDK:** ^3.x.x
- **Paketler:** Sadece temel `material.dart` paketi kullanılmıştır.

## Projeyi Çalıştırma Adımları
1. Bilgisayarınıza Flutter SDK'nın kurulu olduğundan emin olun.
2. Proje dizininde bir terminal açın.
3. Bağımlılıkları yüklemek için şu komutu çalıştırın:
   ```bash
   flutter pub get