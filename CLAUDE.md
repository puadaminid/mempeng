# Mempeng

Aplikasi produktivitas gratis untuk Android dan iOS. Membantu pengguna memilih sedikit tugas paling berdampak, lalu mengerjakannya dalam sesi fokus tanpa distraksi. Setiap fitur berakar pada metode berbasis riset atau praktik teruji.

## Dokumen acuan (baca sebelum mengerjakan fitur)
- `docs/PRD.md` — tujuan, persona, daftar fitur MVP vs nanti, alur harian
- `docs/metode.md` — metode ilmiah di balik tiap fitur dan kekuatan buktinya
- `docs/desain.md` — aturan visual (hitam-putih, minimalis)
- `docs/keputusan.md` — log keputusan; tambahkan entri setiap ada keputusan baru

## Keputusan inti
- Platform: Android dan iOS, plus versi laptop (web app yang bisa di-install, PWA) dari kode Flutter yang sama
- Stack: Flutter (Dart) + platform channel native (Kotlin untuk Android, Swift untuk iOS) untuk blokir distraksi dan waktu layar
- Data: lokal di perangkat saja, tanpa akun/login, tanpa server, tanpa analytics pihak ketiga
- Model bisnis: gratis
- Bahasa UI: Bahasa Indonesia, string disimpan terpisah (siap dwibahasa)

## Aturan kerja
- Setiap fitur baru harus menyebut metode dasarnya dari `docs/metode.md`. Jujur bila buktinya lemah: Pareto, Pomodoro, Eisenhower adalah heuristik, bukan "terbukti ilmiah".
- MVP dulu. Ide di luar daftar MVP dicatat sebagai "Nanti" di PRD, jangan dibangun.
- Sebelum perubahan besar (lebih dari ~3 file atau mengubah struktur data), jelaskan rencana singkat dan tunggu persetujuan.
- Jawab dan jelaskan dalam Bahasa Indonesia. Kode, nama variabel, dan commit dalam bahasa Inggris.
- Privasi: data waktu layar dan daftar app tidak boleh keluar dari perangkat.

- Nama metode asing tidak diterjemahkan (Eat the Frog, Pomodoro Technique, Eisenhower Matrix). Penjelasannya dalam Bahasa Indonesia.

## Aturan desain (ringkas)
Hitam dan putih, netral, minimalis. Abu-abu hanya untuk status (nonaktif, pemisah). Tanpa warna aksen, gradien, atau dekorasi. Detail di `docs/desain.md`. Logo: `assets/logo.png`.

## Catatan teknis platform
- Tidak ada app pihak ketiga yang boleh menyalakan mode pesawat atau Focus mode iOS. Mempeng meniru efeknya: bisukan notifikasi + kunci app.
- Android: Notification Policy Access (Do Not Disturb) + NotificationListenerService untuk pengecualian per app; UsageStatsManager untuk waktu layar; overlay/Accessibility Service untuk layar kunci app.
- iOS: Screen Time API (FamilyControls, ManagedSettings, DeviceActivity). Butuh entitlement Family Controls dari Apple — ajukan sejak awal. Pengecualian notifikasi per app di iOS terbatas; dokumentasikan perbedaannya.
- Tombol Buka Darurat harus selalu bisa diakses saat blokir aktif.

## Perintah
Proyek Flutter ada di `app/` (dibuat dengan `flutter create --org com.mempeng --platforms android,ios`).
```
cd app
flutter pub get
flutter run
flutter test
flutter analyze
dart run build_runner build --delete-conflicting-outputs   # setelah mengubah tabel drift
```
Catatan teknis: Flutter 3.50 memakai `package:material_ui/material_ui.dart` (bukan `package:flutter/material.dart`). Delegasi lokalisasi diambil dari `GlobalMaterialLocalizations.delegates` milik material_ui.
Versi laptop: `flutter build web --release --no-web-resources-cdn` (butuh `web/sqlite3.wasm` dan `web/drift_worker.js`). Lebar ≥ 1100 px memakai `DesktopHome` (dasbor `DashCard`): jam + kalender kiri, To-Do + kata motivasi tengah, `FocusPanel(compact)` + Jurnal kanan; kartu di `lib/features/desktop/cards.dart`. Timer mengambang: `lib/services/floating_timer_web.dart` (canvas → video Picture-in-Picture, tick dari Web Worker).
Status fitur dan langkah berikutnya: `app/README.md`.
