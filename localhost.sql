-- Database untuk aplikasi Profil Mahasiswa
CREATE DATABASE IF NOT EXISTS profil_mahasiswa
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE profil_mahasiswa;

CREATE TABLE IF NOT EXISTS pesan_kontak (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    nama VARCHAR(50) NOT NULL,
    email VARCHAR(254) NOT NULL,
    semester TINYINT UNSIGNED NOT NULL,
    tanggal_kunjungan DATE NOT NULL,
    jenis_pesan ENUM('pertanyaan', 'saran') NOT NULL,
    minat VARCHAR(100) NOT NULL,
    prodi ENUM('SI', 'TI') NOT NULL,
    pesan VARCHAR(300) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    INDEX idx_pesan_kontak_email (email),
    INDEX idx_pesan_kontak_tanggal (tanggal_kunjungan),
    CONSTRAINT chk_pesan_kontak_semester CHECK (semester BETWEEN 1 AND 14)
) ENGINE=InnoDB;
