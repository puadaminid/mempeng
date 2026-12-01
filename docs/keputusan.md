# Log Keputusan

Tambahkan entri baru di atas. Format: tanggal · keputusan · alasan singkat.

| Tanggal | Keputusan | Alasan |
| --- | --- | --- |
| 2026-12-01 | Kartu Google Kalender di dasbor laptop diganti kalender bawaan: atas kalender satu bulan (minggu mulai Senin; titik di tanggal yang punya catatan), bawah agenda hari ini atau tanggal yang diklik. Agenda = catatan kategori Dijadwalkan yang bertanggal, dibaca dari tabel catatan yang sama sehingga selalu sama dengan Inbox. Tombol + menambah catatan Dijadwalkan di tanggal itu. Tombol Tambah ke Google Kalender dan embed Google dihapus. Dasar: Eisenhower Matrix kuadran "jadwalkan" dan Time Blocking (heuristik) | Permintaan Amin; tanpa akun, tanpa iframe pihak ketiga, data tetap di perangkat |
| 2026-11-30 | Pomodoro: pilihan jumlah sesi (1–8, bawaan 1). Lebih dari 1 sesi: fokus dan jeda berganti otomatis sampai sesi terakhir (termasuk jedanya) selesai; Lewati jeda langsung ke sesi berikutnya; tiap sesi fokus tercatat sendiri. 1 sesi tetap alur lama (jeda dimulai sendiri). Dasar: Pomodoro Technique (Cirillo) dan istirahat terjadwal; heuristik, bukti langsung terbatas | Permintaan Amin; tidak perlu menekan tombol di antara sesi |
| 2026-11-30 | Catatan punya Judul dan Sub judul; di daftar hanya judul tampil, sub judul muncul saat judul diklik; catatan bisa diedit. Dropdown kategori di kanan: Prioritas, Dijadwalkan, Delegasikan, Nanti (= empat kuadran Eisenhower Matrix, heuristik). Dijadwalkan punya tanggal (jam opsional) dan tombol Tambah ke Google Kalender (link isian Google, pengguna klik Simpan sendiri). Struktur data v2: kolom detail, scheduled_at, schedule_has_time; data lama tetap | Permintaan Amin; tanpa akun/server sehingga Mempeng tidak menulis langsung ke kalender (butuh OAuth) |
| 2026-11-28 | Laptop: halaman utama berisi catatan tugas (kiri), Pomodoro (tengah), Refleksi/Metode (kanan); mode gelap bawaan | Permintaan pengguna: Pomodoro dan tugas di tampilan utama |
| 2026-11-28 | Laptop: timer mengambang lewat video Picture-in-Picture, dibuka dari tombol Mulai fokus | Jalan di Safari dan Chrome tanpa app native; selalu di atas app lain saat bekerja |
| 2026-11-30 | Saat dipakai sebagai wallpaper Plash (macOS), dasbor menyisakan ruang 96 px di bawah untuk Dock | Tombol Simpan jurnal dan bagian bawah kartu tertutup Dock |
| 2026-11-30 | Kata motivasi berganti tiap 30 menit; hanya kutipan dengan sumber jelas dari CEO, filsuf, atau penemu ternama (nama, peran, dan sumber ditulis) | Permintaan Amin; kutipan yang atribusinya diragukan tidak dipakai |
| 2026-11-30 | Dasbor laptop mengikuti susunan sketsa Amin (sketsa hanya petunjuk tata letak). Mode gelap hitam pekat: kartu hampir hitam (#0A0A0A) bergaris tipis di latar hitam (#000). Kiri jam + Google Kalender, tengah To-Do List + Kata motivasi, kanan Pomodoro + Jurnal. Metode pindah ke tombol di header | Permintaan pengguna; semua yang dipakai harian terlihat sekaligus |
| 2026-11-30 | Google Kalender hanya ditampilkan lewat embed resmi Google (iframe) dari alamat yang ditempel pengguna; Mempeng tidak membaca atau menyimpan isi kalender | Tetap tanpa server dan tanpa akun di Mempeng |
| 2026-11-30 | Jurnal memakai kolom refleksi harian yang sama (tanpa ubah struktur data) | Satu tempat menulis di akhir hari |
| 2026-11-30 | Mode gelap: kartu Google Kalender dibalik warnanya (CSS filter invert + hue-rotate) | Sematan Google tidak punya tema gelap; kartu putih terang mengganggu dasbor gelap |
| 2026-11-28 | Tambah versi laptop sebagai web app yang bisa di-install (PWA); di layar lebar semua fitur tampil dalam satu halaman | Memasang di iOS sulit; laptop cukup pakai Chrome/Edge, satu kode Flutter yang sama |
| 2026-11-28 | Versi laptop: data di IndexedDB browser, nada berbunyi selama jendela terbuka, tanpa Mode Blokir | Browser tidak bisa membisukan app lain atau menjadwalkan alarm |
| 2026-11-28 | Mitigasi: timer dihitung dari jam mulai; iOS rilis awal tanpa Mode Blokir; Jangan Ganggu dipulihkan otomatis | Risiko timer mati di latar belakang, entitlement Apple, DND tertinggal aktif |
| 2026-11-28 | Nada akhir sesi pelan (lonceng/kayu/getar), diulang sekali setelah 30 detik | Tidak mengagetkan; tetap terdengar saat blokir (aliran alarm) |
| 2026-11-28 | Layar Pomodoro hanya timer besar; kontrol muncul 5 detik saat layar disentuh | Satu hal utama per layar; Buka darurat tetap satu sentuhan |
| 2026-11-28 | Pustaka metode di dalam app (tab Metode, ikon ⓘ, kartu kenalan); nama metode asing tidak diterjemahkan | Sasaran: semua orang yang ingin fokus; terjemahan terdengar aneh |
| 2026-11-28 | Tugas prioritas yang belum selesai kembali ke Inbox esok hari | Prioritas dipilih ulang setiap pagi |
| 2026-11-28 | Stack app: Riverpod, drift (SQLite), flutter_local_notifications, MethodChannel ke Kotlin | Teruji, mudah diuji, tanpa server |
| 2026-11-28 | Desain hitam-putih, netral, minimalis; logo titik fokus | Selaras dengan tujuan app: mengurangi distraksi |
| 2026-11-28 | Batas waktu layar diatur pengguna; tombol Buka Darurat selalu ada | Pengguna tetap memegang kendali; keamanan saat darurat |
| 2026-11-28 | Pengguna memilih app yang notifikasinya dikecualikan dari blokir | Pesan penting (keluarga, kerja) tidak terlewat |
| 2026-11-28 | Data lokal saja, tanpa akun/login | Privasi data waktu layar; MVP lebih sederhana |
| 2026-11-28 | Gratis | — |
| 2026-11-28 | Android dan iOS sejak rilis pertama; Flutter + modul native | Satu kode UI, fitur blokir butuh API native |
| 2026-11-27 | Nama aplikasi: Mempeng | — |
