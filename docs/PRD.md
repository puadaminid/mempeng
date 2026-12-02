# PRD – Mempeng

Versi: 28 Nov 2026

## Ringkasan produk
Mempeng membantu pengguna memilih sedikit tugas yang paling berdampak setiap hari, lalu mengerjakannya dalam sesi fokus tanpa distraksi. Setiap fitur berakar pada metode yang punya dasar riset atau praktik teruji, seperti Pareto 80/20, Eisenhower Matrix, Pomodoro, dan Time Blocking.

Masalah yang diselesaikan:
- Daftar tugas terlalu panjang sehingga pengguna sibuk tapi tidak produktif.
- Sulit membedakan tugas penting dari yang sekadar mendesak.
- Fokus mudah pecah oleh notifikasi dan perpindahan tugas.
- Aplikasi to-do biasa hanya mencatat, tidak membantu memprioritaskan atau menjaga fokus.

## Tujuan & metrik keberhasilan
Tujuan utama: pengguna menyelesaikan 1–3 tugas berdampak tinggi setiap hari dengan waktu fokus yang terukur.

Karena data hanya lokal, metrik dihitung di perangkat dan ditampilkan ke pengguna sendiri.

| Metrik | Target awal (MVP) | Cara mengukur |
| --- | --- | --- |
| Tugas prioritas selesai per hari | ≥ 2 | Tugas bertanda "20% teratas" yang ditandai selesai |
| Menit fokus per hari | ≥ 75 menit | Total sesi Pomodoro yang tuntas |
| Sesi fokus yang tuntas | ≥ 70% | Sesi selesai dibanding sesi dimulai |

Angka target masih asumsi awal.

## Sasaran pengguna
Semua orang yang ingin fokus. Karena itu setiap metode dijelaskan di dalam app (apa itu, siapa yang mempopulerkan, seberapa kuat buktinya).

## Persona pengguna
| Persona | Situasi | Kebutuhan utama |
| --- | --- | --- |
| Rani, mahasiswa tingkat akhir (22) | Skripsi, organisasi, kerja part-time; sering menunda | Memecah tugas besar dan memulai tanpa menunda |
| Dimas, pekerja remote (29) | Banyak rapat dan chat, kerja dari rumah | Melindungi blok waktu untuk kerja mendalam |
| Sari, wirausaha UMKM (35) | Mengurus semua hal sendiri | Memilih sedikit hal yang paling menghasilkan |

## Fitur: MVP vs nanti
| Fitur | Metode dasar | Tahap |
| --- | --- | --- |
| Inbox tugas cepat (catat semua tugas) | Getting Things Done (capture) | MVP |
| Tandai "20% berdampak terbesar" (maks. 3 per hari) | Pareto 80/20 | MVP |
| Matriks Penting–Mendesak untuk memilah tugas | Eisenhower Matrix | MVP |
| Timer fokus 25/5 yang bisa diatur | Pomodoro | MVP |
| Mode Blokir Distraksi | Kurangi gangguan & task switching | MVP |
| Peringatan penggunaan HP | Self-monitoring & nudge | MVP |
| "Tugas katak" yang dikerjakan pertama di pagi hari | Eat the Frog | MVP |
| Rencana kecil "jika–maka" saat membuat tugas | Implementation Intentions | MVP |
| Refleksi harian 2 menit | Refleksi & self-monitoring | MVP |
| Pustaka metode: penjelasan, asal-usul, dan dukungan riset tiap metode | Semua metode (lihat metode.md) | MVP |
| Laptop: kalender bawaan satu bulan + agenda tanggal terpilih dari catatan Dijadwalkan | Eisenhower Matrix (jadwalkan), Time Blocking (melihat jadwal; heuristik) | MVP (permintaan pengguna) |
| Laptop: Kata motivasi harian | Tanpa dasar riset kuat; pengingat ringan saja | MVP (permintaan pengguna) |
| Blok waktu di kalender | Time Blocking | Nanti |
| Mode Deep Work (sesi 60–90 menit) | Deep Work | Nanti |
| Statistik mingguan pola fokus dan waktu layar | Self-monitoring | Nanti |
| Pecah tugas besar jadi langkah 2 menit | Two-Minute Rule | Nanti |

### Mode Blokir Distraksi
- Aktif selama sesi fokus: semua notifikasi dibisukan dan app pengganggu dikunci, efeknya seperti mode pesawat.
- Pengguna memilih sendiri app mana yang notifikasinya dikecualikan (tetap boleh masuk).
- Tombol **Buka Darurat** selalu tersedia untuk membuka blokir kapan saja.

### Peringatan penggunaan HP
- Batas waktu diatur sendiri oleh pengguna, per hari atau per sesi untuk app tertentu (misal 2 jam/hari, atau 20 menit/sesi media sosial).
- Saat batas terlewati, muncul peringatan dengan pilihan: "Mulai sesi fokus", "Istirahat 5 menit", atau "Lanjut 5 menit lagi".
- Peringatan naik bertahap: notifikasi → layar penuh → jeda tunggu 10 detik sebelum app bisa dibuka lagi.
- Buka Darurat juga berlaku di sini.

## Alur pengguna harian
1. **Pagi (2 menit):** buka app, lihat inbox, pilih maksimal 3 tugas "20% teratas". Satu ditandai sebagai katak.
2. **Rencana:** untuk tiap tugas prioritas, isi "jika [waktu/tempat], maka aku [langkah pertama]".
3. **Fokus:** mulai Pomodoro dari tugas katak. Mode Blokir Distraksi aktif otomatis selama sesi.
4. **Siang:** tugas baru masuk ke inbox, lalu dipilah lewat matriks Eisenhower tanpa mengganggu sesi fokus.
5. **Malam (2 menit):** refleksi singkat berisi tugas yang selesai, menit fokus, dan satu hal yang akan diperbaiki besok.

## Keputusan teknis
| Aspek | Keputusan |
| --- | --- |
| Platform | Android dan iOS sejak rilis pertama |
| Stack | Flutter + modul native Kotlin/Swift untuk blokir distraksi dan waktu layar; tanpa server |
| Penyimpanan | Lokal di perangkat saja, tanpa akun/login |
| Model bisnis | Gratis |
| Bahasa UI | Bahasa Indonesia, siap dwibahasa |
| Blokir – Android | Do Not Disturb (Notification Policy Access), NotificationListenerService, overlay/Accessibility Service |
| Blokir – iOS | Screen Time API (FamilyControls, ManagedSettings) |
| Waktu layar | Android: UsageStatsManager; iOS: DeviceActivity |

Tidak ada app pihak ketiga yang boleh menyalakan mode pesawat sungguhan. Mempeng meniru efeknya dengan membisukan notifikasi dan mengunci app.
