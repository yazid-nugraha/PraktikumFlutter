# Praktikum Pemrograman Mobile — Flutter

## Identitas
- **Nama:** Muhammad Yazid Nugraha
- **NIM:** H1D024040
- **Shift KRS:** I

---

## Modul 2 — Flutter Widget and Design
### Hello World
<img src="screenshots/hello_world.png" width="260" />

### Widget Column
<img src="screenshots/column_widget.png" width="260" />

### Widget Row
<img src="screenshots/row_widget.png" width="260" />

### Form Produk
<img src="screenshots/produk_form.png" width="260" />

### Detail Produk
<img src="screenshots/produk_detail.png" width="260" />

### List Data Produk
<img src="screenshots/produk_page.png" width="260" />

---

## Modul 3 — Routes, Side Menu, Login, dan Local Storage
<img src="screenshots/modul_3.gif" width="260" />

---

## Modul 4 — Flutter CRUD with CodeIgniter 4 REST API, MySQL, XAMPP & Postman

### 1. Deskripsi Modul
Modul 4 mengimplementasikan arsitektur aplikasi mobile client-server lengkap yang menghubungkan frontend Flutter dengan RESTful API berbasis **CodeIgniter 4**, database **MySQL** yang dijalankan melalui **XAMPP**, serta verifikasi fungsionalitas endpoint menggunakan **Postman**.

### 2. Tangkapan Layar Aplikasi (Hasil Implementasi)
| Screenshot 1: List Produk | Screenshot 2: Tambah Produk |
| :---: | :---: |
| <img src="screenshots/modul_4_list_produk.png" width="260" alt="List Produk" /> | <img src="screenshots/modul_4_tambah_produk.png" width="260" alt="Tambah Produk" /> |
| **Screenshot 3: Detail Produk** | **Screenshot 4: Ubah Produk** |
| <img src="screenshots/modul_4_detail_produk.jpg" width="260" alt="Detail Produk" /> | <img src="screenshots/modul_4_ubah_produk.png" width="260" alt="Ubah Produk" /> |

---

### 3. Lingkungan Pengembangan (macOS Apple Silicon)
- **Sistem Operasi:** macOS (Apple Silicon arm64)
- **Flutter SDK:** Flutter 3.47.9 (Channel Stable)
- **Dart SDK:** Dart 3.13.7
- **Web Server:** Apache 2.4.56 via XAMPP macOS (`/Applications/XAMPP/xamppfiles/`)
- **Database Server:** MariaDB 10.4.28 / MySQL port 3306
- **PHP CLI:** PHP 8.4.14 (Homebrew) & PHP 8.2.4 (XAMPP Apache)
- **Composer:** Composer 2.8.12
- **REST Client:** Postman Desktop macOS (`/Applications/Postman.app`)

---

### 4. Struktur Database MySQL (`toko_api`)
Database yang digunakan bernama `toko_api` dengan 3 tabel sesuai spesifikasi modul:

```sql
CREATE DATABASE IF NOT EXISTS toko_api;
USE toko_api;

-- Tabel member
CREATE TABLE IF NOT EXISTS member (
    id INT NOT NULL AUTO_INCREMENT,
    nama VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    PRIMARY KEY(id)
);

-- Tabel member_token
CREATE TABLE IF NOT EXISTS member_token (
    id INT NOT NULL AUTO_INCREMENT,
    member_id INT NOT NULL,
    auth_key VARCHAR(255) NOT NULL,
    FOREIGN KEY (member_id) REFERENCES member(id)
        ON UPDATE CASCADE ON DELETE NO ACTION,
    PRIMARY KEY(id)
);

-- Tabel produk
CREATE TABLE IF NOT EXISTS produk (
    id INT NOT NULL AUTO_INCREMENT,
    kode_produk VARCHAR(255) NOT NULL,
    nama_produk VARCHAR(255) NOT NULL,
    harga INT NOT NULL,
    PRIMARY KEY(id)
);
```

---

### 5. Backend CodeIgniter 4 (`toko-api`)
Backend berada pada direktori web server XAMPP macOS:
`/Applications/XAMPP/xamppfiles/htdocs/toko-api/`

Struktur Backend:
```text
toko-api/
├── app/
│   ├── Config/
│   │   ├── Database.php      # Konfigurasi koneksi database toko_api
│   │   └── Routes.php        # Konfigurasi rute REST API
│   ├── Controllers/
│   │   ├── RestfulController.php    # Base controller dengan format response JSON
│   │   ├── RegistrasiController.php # Endpoint registrasi & enkripsi password
│   │   ├── LoginController.php      # Endpoint autentikasi login & token generator
│   │   └── ProdukController.php     # Endpoint CRUD produk
│   └── Models/
│       ├── MRegistrasi.php   # Model tabel member
│       ├── MMember.php       # Model query member login
│       ├── MLogin.php        # Model tabel member_token
│       └── MProduk.php       # Model tabel produk
└── public/
    └── index.php             # Front controller
```

#### Catatan Perbedaan Spesifikasi Rute (PDF Hal. 11 vs Hal. 25)
> [!NOTE]
> Pada tabel spesifikasi API di halaman 11 modul, endpoint update didokumentasikan sebagai `POST /produk/{id}/update`. Namun pada implementasi rute CodeIgniter halaman 25, rute yang diterapkan adalah `PUT /produk/{id}` sesuai standar RESTful.
>
> Pada backend ini, rute utama yang diprioritaskan adalah **`PUT /produk/{id}`** dan alias `POST /produk/{id}/update` tetap disediakan agar backward-compatible dengan kedua referensi dokumen.

---

### 6. Daftar Endpoint REST API
Base URL: `http://localhost/toko-api/public` (atau `http://10.0.2.2/toko-api/public` untuk Android Emulator)

Format Respon Standar:
```json
{
  "code": 200,
  "status": true,
  "data": {}
}
```

| Fitur | Method | Endpoint | Keterangan |
| :--- | :---: | :--- | :--- |
| **Registrasi** | `POST` | `/registrasi` | Mendaftarkan akun member baru (password di-hash) |
| **Login** | `POST` | `/login` | Autentikasi akun & mengembalikan auth token |
| **List Produk** | `GET` | `/produk` | Mengambil seluruh data produk |
| **Tambah Produk**| `POST` | `/produk` | Menyimpan produk baru |
| **Detail Produk**| `GET` | `/produk/{id}` | Mengambil detail produk berdasarkan ID |
| **Ubah Produk**  | `PUT` | `/produk/{id}` | Memperbarui data produk berdasarkan ID |
| **Hapus Produk** | `DELETE`| `/produk/{id}` | Menghapus data produk berdasarkan ID |

---

### 7. Pengujian Postman
File konfigurasi Postman tersedia di direktori `postman/`:
1. `postman/Toko_Kita_Modul_4.postman_collection.json` (11 Test Cases otomatis)
2. `postman/Toko_Kita_Local.postman_environment.json` (Environment variabel `base_url = http://localhost/toko-api/public`)

#### Cara Impor ke Postman Desktop:
1. Buka aplikasi **Postman**.
2. Klik tombol **Import** di sudut kiri atas.
3. Pilih file `postman/Toko_Kita_Modul_4.postman_collection.json` dan `postman/Toko_Kita_Local.postman_environment.json`.
4. Pada dropdown Environment (kanan atas), pilih **Toko Kita Local**.
5. Jalankan collection menggunakan fitur **Run collection** atau eksekusi masing-masing endpoint satu per satu.

---

### 8. Frontend Flutter (`belajarflutter`)
Struktur file Modul 4 di dalam `lib/`:
```text
lib/
├── main.dart                 # Entry point aplikasi (Material 2, tema biru)
├── helpers/
│   ├── api.dart              # Client HTTP (GET, POST, PUT, DELETE)
│   ├── api_url.dart          # Konfigurasi dinamis (Android 10.0.2.2 / Desktop localhost)
│   └── user_info.dart        # Helper local storage sesi pengguna
├── model/
│   ├── login.dart            # Model data login
│   ├── registrasi.dart       # Model data registrasi
│   └── produk.dart           # Model data produk
├── bloc/
│   ├── login_bloc.dart       # BLoC logic login
│   ├── registrasi_bloc.dart  # BLoC logic registrasi
│   └── produk_bloc.dart      # BLoC logic CRUD produk
└── ui/
    ├── login_page.dart       # Halaman login terintegrasi API
    ├── registrasi_page.dart  # Halaman registrasi terintegrasi API
    ├── produk_page.dart      # Halaman list produk terintegrasi API & Drawer Logout
    ├── produk_form.dart      # Halaman form tambah & ubah produk
    └── produk_detail.dart    # Halaman detail produk dengan tombol Edit & Delete
```

#### Konfigurasi Jaringan Android Emulator vs Fisik:
- **Android Emulator:** Menggunakan IP gateway khusus `10.0.2.2` untuk mengakses host Mac `localhost`. Terkonfigurasi otomatis di `lib/helpers/api_url.dart`.
- **Perangkat Fisik (Physical Device):** Cukup set variabel `ApiUrl.customBaseUrl = "http://<IP_MAC_LOKAL>/toko-api/public"`.
- **macOS Desktop / Web:** Otomatis menggunakan `http://localhost/toko-api/public`.
