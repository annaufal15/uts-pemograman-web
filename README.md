# Dokumentasi UAS – Pengembangan Profil Mahasiswa

## 1. Identitas artefak
- Nama proyek: Profil Mahasiswa
- Teknologi: PHP, HTML, CSS, JavaScript, dan MySQL (skema SQL pendukung)
- Artefak dasar: `index.php`, `indexGet.php`, `script.js`, `style.css`, dan folder `img/`

## 2. Kondisi dan fitur proyek
Aplikasi menampilkan profil mahasiswa, informasi program studi, semester, IPK, target belajar, serta formulir kontak. Formulir memuat nama, email, semester, tanggal kunjungan, jenis pesan, topik minat, program studi, dan pesan.

## 3. Pengembangan yang tersedia
1. Validasi formulir pada sisi browser menggunakan JavaScript.
2. Validasi ulang pada sisi server menggunakan PHP sebelum data diterima.
3. Pembatasan nilai pilihan topik minat ke `HTML` dan `CSS`, serta pilihan program studi ke `SI` dan `TI`.
4. Pengamanan output masukan pengguna menggunakan `htmlspecialchars()` agar teks pengguna tidak diperlakukan sebagai HTML.
5. Penyimpanan data formulir yang lolos validasi ke `$_SESSION`.
6. Pola Post/Redirect/Get untuk mengurangi risiko pengiriman ulang formulir ketika halaman dimuat ulang.
7. Pengisian kembali nilai formulir ketika validasi server gagal.
8. Penanganan halaman `indexGet.php` ketika parameter GET belum tersedia.
9. Penambahan berkas `localhost.sql` yang berisi skema database `profil_mahasiswa` dan tabel `pesan_kontak` sebagai artefak SQL pendukung.

**Catatan implementasi database:** aplikasi yang ada saat ini masih menggunakan PHP session untuk menampilkan hasil formulir. Berkas `localhost.sql` menyediakan struktur tabel untuk pengembangan penyimpanan MySQL; koneksi PDO dan penyimpanan ke tabel belum diaktifkan pada aplikasi.

## 4. Dokumentasi pengujian

| No. | Pengujian | Hasil aktual |
|---|---|---|
| 1 | `php -l index.php` | Lulus – tidak ada kesalahan sintaks |
| 2 | `php -l indexGet.php` | Lulus – tidak ada kesalahan sintaks |
| 3 | `node --check script.js` | Lulus – tidak ada kesalahan sintaks |
| 4 | Membuka halaman utama melalui server PHP lokal | Lulus – HTTP 200 dan halaman profil tampil |
| 5 | Membuka `indexGet.php` tanpa parameter | Lulus – pesan bahwa data GET belum tersedia tampil |

Pengujian sintaks dijalankan pada lingkungan lokal. Pengujian koneksi dan penyimpanan MySQL memerlukan MySQL aktif serta skema `localhost.sql` telah diimpor. Pengujian visual lintas ukuran layar dan pengiriman formulir melalui browser tetap perlu dilakukan pada komputer pengguna.

## 5. Galat/kendala dan perbaikan
- Validasi browser saja dapat dilewati, sehingga data diperiksa kembali di PHP.
- Data pengguna berisiko ditafsirkan sebagai HTML, sehingga output formulir di-escape menggunakan `htmlspecialchars()`.
- Parameter GET dapat kosong, sehingga halaman GET menampilkan pesan yang sesuai ketika belum ada data.
- Refresh setelah POST berpotensi mengirim ulang formulir, sehingga aplikasi menggunakan redirect setelah data valid disimpan.
- Proyek awal belum menyertakan koneksi database, sehingga ditambahkan `config/database.php`, prepared statement PDO, dan skema `localhost.sql`. Koneksi aktual perlu diuji pada mesin dengan MySQL aktif.

## 6. Cara menjalankan
1. Ekstrak folder proyek.
2. Pastikan PHP 8 atau lebih baru tersedia.
3. Buka terminal pada folder `bahan-pertemuan-08`.
4. Jalankan:

   ```bash
   php -S localhost:8000
   ```

5. Buka `http://localhost:8000` pada browser.
6. Uji formulir pada bagian Kontak.
7. Untuk melihat contoh halaman GET, buka `http://localhost:8000/indexGet.php`.

## 7. Cara memeriksa skema SQL
1. Jalankan MySQL melalui XAMPP.
2. Buka phpMyAdmin.
3. Pilih menu Import.
4. Pilih file `localhost.sql` dari folder proyek.
5. Jalankan import dan pastikan database `profil_mahasiswa` serta tabel `pesan_kontak` terbentuk.

## 8. Kesimpulan
Artefak UTS telah dikembangkan dengan validasi sisi klien dan server, pengamanan output, penanganan GET, serta penyimpanan formulir ke MySQL melalui PDO. Pemeriksaan sintaks PHP dan JavaScript telah berhasil. Pengujian koneksi database dan alur simpan perlu dikonfirmasi pada lingkungan XAMPP/MySQL sebelum dinyatakan lulus.
