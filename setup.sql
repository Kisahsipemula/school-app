-- Setup database db_school (Session 12)
-- Jalankan di phpMyAdmin -> tab SQL.
-- PERINGATAN: TRUNCATE menghapus semua baris students (disengaja).

CREATE DATABASE IF NOT EXISTS db_school;
USE db_school;

-- Tabel students dari modul sebelumnya (dibuat hanya jika belum ada)
CREATE TABLE IF NOT EXISTS students (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nim VARCHAR(20) NOT NULL,
  name VARCHAR(100) NOT NULL,
  major VARCHAR(50) NULL
);

-- 1. Tabel baru untuk jurusan
CREATE TABLE IF NOT EXISTS majors (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL UNIQUE
);

INSERT IGNORE INTO majors (name) VALUES
('Informatics'), ('Information Systems'), ('Computer Science');

-- 2. Ganti kolom teks students.major dengan foreign key
TRUNCATE TABLE students;
ALTER TABLE students DROP COLUMN major;
ALTER TABLE students ADD major_id INT NOT NULL;
ALTER TABLE students
  ADD CONSTRAINT fk_students_major
  FOREIGN KEY (major_id) REFERENCES majors(id)
  ON DELETE RESTRICT;

-- 3. Data contoh
INSERT INTO students (nim, name, major_id) VALUES
('2301001', 'Andi Pratama', 1),
('2301002', 'Siti Rahma', 2),
('2301003', 'Budi Santoso', 1),
('2301004', 'Dewi Lestari', 3);

-- 4. Tabel akun pengguna
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('admin', 'staff') NOT NULL DEFAULT 'staff'
);
