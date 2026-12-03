DOKUMENTASI UAS

Pengembangan Proyek Profil Mahasiswa

1. Deskripsi Proyek

Proyek ini merupakan aplikasi Profil Mahasiswa berbasis PHP, HTML, CSS, dan JavaScript. Aplikasi menampilkan informasi mahasiswa serta menyediakan formulir kontak.

2. Tujuan Pengembangan

* Mengembangkan fitur dari artefak UTS.
* Meningkatkan validasi formulir.
* Memperbaiki keamanan pengolahan data.
* Menyiapkan penyimpanan data menggunakan MySQL.

3. Pengembangan yang Dilakukan

1. Memeriksa dan mengembangkan kode program.
2. Menggunakan validasi JavaScript pada formulir.
3. Menambahkan validasi data pada PHP.
4. Menggunakan htmlspecialchars untuk keamanan output.
5. Menyiapkan koneksi database menggunakan PDO.
6. Menyiapkan tabel pesan kontak melalui localhost.sql.
7. Menambahkan dokumentasi proyek.

4. Pengujian

Pengujian sintaks yang telah dilakukan:

* index.php: berhasil.
* indexGet.php: berhasil.
* database.php: berhasil.
* script.js: berhasil.

Pengujian koneksi MySQL dan penyimpanan data melalui browser masih perlu dilakukan pada lingkungan XAMPP.

5. Kendala dan Perbaikan

* Validasi data diperiksa kembali menggunakan PHP.
* Output pengguna diamankan menggunakan htmlspecialchars.
* Parameter GET kosong ditangani dengan pesan yang sesuai.
* Koneksi database disiapkan menggunakan PDO.
* Struktur database disediakan dalam localhost.sql.

6. Cara Menjalankan Program

1. Instal dan jalankan XAMPP.
2. Aktifkan Apache dan MySQL.
3. Import localhost.sql melalui phpMyAdmin.
4. Pastikan file konfigurasi database tersedia pada lokasi yang sesuai.
5. Jalankan proyek melalui localhost.
6. Uji halaman profil dan formulir kontak.

7. Kesimpulan

Pengembangan proyek UAS dilakukan dengan meningkatkan validasi, keamanan, dan menyiapkan integrasi database. Pengujian sintaks telah berhasil, sedangkan pengujian database secara langsung perlu dilanjutkan pada komputer dengan XAMPP.
