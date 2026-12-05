# Planora — Profesyonel Planlama ve Çizelge Tasarlama

Flutter + Dart ile hazırlanmış, çevrimdışı çalışmaya uygun Android planlama uygulaması başlangıç projesidir. Mimari feature-first/layered yapıdadır: `data`, `domain`, `presentation`.

## İçerik

- Material 3 arayüz, açık/koyu tema
- Ana sayfa, günlük akış, sıradaki program kartı
- Tekrarlanan / tek seferlik / serbest çizelge program oluşturma
- Gün/hafta/ay takvim görünümü için temel ekran
- Kategorili şablon merkezi
- Ayarlar, bildirim izinleri, yedekleme ve uygulama kilidi girişleri
- Riverpod durum yönetimi ve go_router navigasyonu
- Drift + SQLite için veritabanı katmanı eklenmeye hazır
- PDF/yazdırma ve Kotlin bildirim entegrasyonu için platform köprüsü

## Kurulum

Flutter 3.24+ ve Android Studio gereklidir.

```bash
flutter pub get
 dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter run
```

Android 13+ bildirim izni `POST_NOTIFICATIONS`, alarm bildirimi ve yeniden başlatma akışı `android/app/src/main/kotlin/.../MainActivity.kt` içinde genişletilebilir. PDF için `pdf` ve `printing` paketleri pubspec'e eklenmiştir.

## Sonraki geliştirme adımları

1. Drift tablolarını ve generated database dosyasını eklemek.
2. Program ve giriş CRUD işlemlerini SQLite repository ile bağlamak.
3. Görsel çizelge editöründe hücre birleştirme, sürükle-bırak ve undo/redo komut geçmişini tamamlamak.
4. Kotlin `NotificationManager` + `AlarmManager` ile canlı geri sayım bildirimini bağlamak.
5. PDF belge üretimi, yazdırma önizlemesi ve JSON yedekleme/geri yüklemeyi eklemek.
