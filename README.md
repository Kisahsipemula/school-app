# School App – Relational CRUD & User Management (Go)

Praktikum Session 12: tabel relasional (JOIN & FOREIGN KEY), SQL injection, login dengan session,
role (admin/staff), dan manajemen user.

**Stack:** Go (`net/http`, `database/sql`, `html/template`), MySQL/MariaDB (XAMPP), bcrypt, Bootstrap 5.

## Struktur
```
go.mod
setup.sql               skrip database (majors, students, users)
main.go                 template + routes + web server
db.go                   koneksi database + helper error MySQL
auth.go                 session + middleware requireLogin / requireAdmin
handlers_students.go    students: JOIN, create, edit, delete
handlers_auth.go        login & logout
handlers_users.go       manajemen user (admin)
cmd/seedadmin/main.go   membuat admin pertama (jalankan sekali)
templates/              index, create, edit, navbar, login, users
```

## Menjalankan
1. Nyalakan MySQL di XAMPP, lalu jalankan `setup.sql` di phpMyAdmin (tab SQL).
   > `TRUNCATE` menghapus semua data `students` (disengaja).
2. Unduh dependensi:
   ```
   go mod tidy
   ```
3. Buat admin pertama (sekali saja):
   ```
   go run ./cmd/seedadmin
   ```
   Akun: `admin` / `admin123`. Setelah itu **hapus folder `cmd/`** agar tidak ada password default tertinggal.
4. Jalankan server:
   ```
   go run .
   ```
   Buka http://localhost:8080

## Hak akses
| Halaman | Akses |
|---|---|
| `/login`, `/logout` | publik |
| `/`, `/create`, `/edit` | user yang login |
| `/delete`, `/users` | admin saja (403 untuk staff) |

## Catatan keamanan
- Semua query memakai placeholder `?` (anti SQL injection).
- Password disimpan sebagai hash bcrypt; session disimpan di memori server (restart = logout semua).
- Untuk produksi: gunakan HTTPS + `Secure: true` pada cookie, token CSRF, ubah delete menjadi POST,
  batasi percobaan login, dan simpan session di database.
- Konfigurasi DB (`root` tanpa password) hanya untuk lingkungan belajar lokal.
