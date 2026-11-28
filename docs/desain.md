# Aturan Desain Mempeng

Prinsip: hitam dan putih, netral, minimalis. Tidak ada warna yang tidak perlu. Fokus pengguna adalah satu tugas, jadi layar hanya menampilkan satu hal utama.

## Warna
| Token | Mode terang | Mode gelap | Dipakai untuk |
| --- | --- | --- | --- |
| `background` | #FFFFFF | #000000 | Latar layar |
| `foreground` | #000000 | #FFFFFF | Teks, ikon, tombol utama |
| `muted` | #8A8A8A | #8A8A8A | Teks sekunder, status nonaktif |
| `border` | #E6E6E6 | #262626 | Garis pemisah, outline |
| `surface` | #F5F5F5 | #121212 | Kartu, kolom input |

Aturan:
- Tanpa warna aksen, gradien, atau bayangan berwarna. Abu-abu hanya untuk status dan pemisah.
- Status penting (peringatan, blokir aktif) dibedakan lewat **kontras dan ukuran**, bukan warna merah/hijau.
- Tombol utama: isi hitam, teks putih (terbalik di mode gelap). Tombol sekunder: outline.

## Tipografi
- Satu keluarga huruf sans-serif sistem (SF Pro di iOS, Roboto di Android) atau satu font netral seperti Inter.
- Maksimal 3 ukuran per layar. Timer fokus boleh sangat besar sebagai satu-satunya elemen dominan.

## Tata letak
- Banyak ruang kosong. Kelipatan jarak 8 px.
- Satu aksi utama per layar.
- Animasi minimal dan pelan; tanpa efek yang menarik perhatian.

## Logo
`assets/logo.png`: titik hitam di tengah lingkaran abu-abu muda, simbol satu titik fokus. Logo boleh dipakai sebagai indikator sesi fokus (misal titik di layar timer).
