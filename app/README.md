# Mempeng (app Flutter)

App fokus berbasis metode ilmiah untuk Android dan iOS. Gratis, tanpa akun, semua data di perangkat.

## Versi laptop (Windows, Mac, Linux)
Versi laptop adalah web app yang bisa di-install (PWA), alamatnya https://puadaminid.github.io/mempeng/. Di layar lebar (≥ 1100 px) halaman utama berupa dasbor kartu gelap di latar hitam pekat: jam digital dan kalender di kiri, To-Do List (Hari ini + Inbox) dan Kata motivasi di tengah, Pomodoro dan Jurnal di kanan. Pustaka metode dibuka dari tombol Metode di atas. Kalender bawaan menampilkan satu bulan; di bawahnya agenda hari ini atau tanggal yang diklik, yaitu catatan Dijadwalkan bertanggal (sama dengan Inbox). Tombol + menambah catatan di tanggal itu. Saat sesi dimulai, timer juga muncul di jendela kecil mengambang (Picture-in-Picture) yang selalu di atas app lain; tombol play/pause di jendela itu menjeda sesi. Jalan di Safari dan Chrome.

Cara memasang:
1. Unggah isi folder `build/web` (atau `mempeng-laptop-web.zip`) ke hosting HTTPS gratis. Pilihan termudah:
   - **GitHub Pages**: taruh proyek di repo GitHub; workflow `.github/workflows/pages.yml` membangun dan menerbitkannya otomatis. Aktifkan di Settings → Pages → Source: GitHub Actions.
   - **Netlify Drop**: buka app.netlify.com/drop lalu seret folder `web` ke sana.
2. Chrome/Edge: buka alamatnya lalu klik ikon "Install" di bilah alamat. Safari (macOS Sonoma ke atas): menu File → Add to Dock. Mempeng muncul sebagai app di desktop/Start menu dan berjalan tanpa internet setelahnya.

Bedanya dengan versi HP:
- Data tersimpan di browser laptop itu saja (IndexedDB), tetap tanpa akun dan tanpa server.
- Nada akhir sesi dan notifikasi berbunyi selama jendela Mempeng terbuka (boleh di belakang).
- Belum ada Mode Blokir (browser tidak bisa membisukan app lain) dan pengingat terjadwal. Pakai Focus Assist (Windows) atau Focus (Mac) bersamaan.

Membangun ulang: `flutter build web --release --no-web-resources-cdn`. File `web/sqlite3.wasm` (sqlite3 3.9.2) dan `web/drift_worker.js` (drift 2.35.4) wajib ada; perbarui keduanya bila versi paket naik.

## Menjalankan
```
flutter pub get
flutter run                 # HP Android/iPhone yang tersambung, atau emulator
flutter test                # 19 test: aturan, database, alur utama
flutter analyze
dart run build_runner build --delete-conflicting-outputs   # setelah mengubah tabel di lib/data/db.dart
```
Butuh Flutter 3.50 (Dart 3.14) atau lebih baru. Teks UI ada di `lib/l10n/app_id.arb` dan dibuat ulang otomatis saat `flutter run`.

## Yang sudah ada (MVP tahap 1–2 + awal tahap 3)
| Fitur | Metode | Status |
| --- | --- | --- |
| Inbox catat cepat, hapus dengan urungkan | Getting Things Done | Selesai |
| Eisenhower Matrix (satu tugas per kartu, 4 kuadran) | Eisenhower Matrix | Selesai |
| Catatan: judul + sub judul (klik untuk buka), edit, dropdown kategori, tanggal jadwal (jam opsional) yang tampil di kalender laptop | Eisenhower Matrix, Implementation Intentions | Selesai |
| Pilih maks. 3 tugas 20% + satu frog | Pareto Principle, Eat the Frog | Selesai |
| Hasil akhir wajib + rencana jika–maka + pengingat jam | Goal Setting, Implementation Intentions | Selesai |
| Timer fokus: layar hitam, hanya timer besar; kontrol muncul 5 detik saat disentuh | Pomodoro Technique | Selesai |
| Nada akhir sesi pelan (lonceng/kayu/getar), diulang sekali setelah 30 detik | Istirahat terjadwal | Selesai |
| Jeda, sesi berikutnya, tandai tugas selesai | Pomodoro Technique | Selesai |
| Jumlah sesi (1–8): fokus dan jeda berganti otomatis sampai semua sesi selesai; atur di kartu Pomodoro atau Pengaturan | Pomodoro Technique, istirahat terjadwal | Selesai |
| Refleksi malam + metrik harian; catatan muncul lagi besok pagi | Self-monitoring | Selesai |
| Pustaka metode (tab Metode, ikon ⓘ, kartu kenalan saat fitur pertama dipakai) | semua | Selesai |
| Pengingat pagi dan malam | Implementation Intentions, Self-monitoring | Selesai |
| Mode Blokir Android: bisukan notifikasi (Jangan Ganggu, hanya alarm) | Gangguan notifikasi | Selesai, perlu diuji di HP |
| Buka darurat (selalu satu sentuhan) | — | Selesai |
| Mode Blokir iOS | — | Belum: menunggu entitlement Family Controls (sesuai mitigasi) |
| Pengecualian notifikasi per app, kunci app (Android) | — | Belum: NotificationListenerService + Accessibility |
| Peringatan penggunaan HP (batas waktu, 3 tingkat) | Self-monitoring & nudge | Belum (Fase 4) |

## Mitigasi risiko yang sudah diterapkan
- **Timer mati di latar belakang**: timer dihitung dari jam mulai yang disimpan, bukan hitungan detik. App boleh ditutup paksa; saat dibuka lagi sesi tetap benar.
- **Entitlement Apple belum ada**: di iPhone, Mode Blokir disembunyikan dan dijelaskan "menyusul"; fitur lain jalan penuh.
- **Nada tidak bunyi di iOS saat senyap**: pilihan "Getar saja" + penjelasan di Pengaturan.
- **Jangan Ganggu tertinggal aktif**: pengaturan Jangan Ganggu pengguna disimpan lalu dikembalikan saat sesi selesai, saat Buka darurat, dan oleh alarm Android walaupun app tidak dibuka lagi.
- **Klaim ilmiah berlebihan**: setiap metode diberi label riset kuat / riset sedang / teruji praktik.

## Struktur
```
lib/
  core/        tema hitam-putih (token dari docs/desain.md), tanggal
  data/        database lokal (drift/SQLite): tasks, focus_sessions, reflections
  domain/      aturan murni: maks. 3 prioritas, kuadran, metrik, FocusClock
  services/    notifikasi lokal + nada, jembatan Mode Blokir (MethodChannel)
  state/       Riverpod: pengaturan, stream data, FocusController
  features/    today, inbox (+ matriks), focus, reflection, methods, settings
  l10n/        teks UI (Bahasa Indonesia, siap dwibahasa)
assets/methods/id.json   isi pustaka metode
android/.../FocusBlocker.kt   Mode Blokir Android
```

## Perlu dikerjakan manual
- **iOS, file nada**: `ios/Runner/mempeng_bell.wav` dan `mempeng_wood.wav` sudah ada, tapi harus ditambahkan ke target Runner di Xcode (seret ke Runner, centang "Copy items"). Tanpa itu iPhone memakai nada bawaan.
- **iOS, entitlement**: ajukan Family Controls ke Apple sekarang (lihat CLAUDE.md).
- **Ikon app iOS**: Android dan web sudah memakai logo Mempeng; ikon iOS masih bawaan Flutter.
- **Sumber di pustaka metode** ditulis dari ingatan; cek sebelum rilis.
- **Versi HP belum diuji di HP sungguhan** (Android SDK tidak bisa diunduh di lingkungan saya). Versi laptop sudah diuji di Chrome: tampilan, simpan data setelah reload, timer, dan nada.
