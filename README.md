# Flutter Auth SQFLite

Aplikasi autentikasi sederhana (Register, Login, dan Dashboard) menggunakan **Flutter** dan **SQFLite** untuk penyimpanan database lokal di perangkat Android.

## Fitur
- **Registrasi Pengguna**: Validasi input nama, format email unik (`UNIQUE`), dan panjang password minimal 6 karakter.
- **Login & Autentikasi Lokal**: Verifikasi kredensial langsung terhadap tabel `users` pada database SQLite perangkat.
- **Dashboard & Logout**: Menampilkan profil pengguna yang sedang masuk beserta tombol keluar sesi.

## Prasyarat (Prerequisites)
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (versi 3.x atau terbaru)
- Android Studio / Android SDK beserta Emulator atau perangkat Android fisik (USB Debugging aktif)
- Git

## Cara Menjalankan Proyek

1. **Clone repositori ini**
   ```bash
   git clone [https://github.com/poetra-d/flutter-auth-sqflite.git](https://github.com/poetra-d/flutter-auth-sqflite.git)
   cd flutter-auth-sqflite
   ```

2. **Unduh seluruh dependensi Flutter**
   ```bash
   flutter pub get
   ```

3. **Pastikan perangkat atau emulator terdeteksi**
   ```bash
   flutter devices
   ```

4. **Jalankan aplikasi**
   ```bash
   flutter run
   ```

## Alur Penggunaan Aplikasi
1. Pada halaman **Login**, tekan **Belum punya akun? Daftar di sini**.
2. Isi **Nama Lengkap**, **Email** (belum pernah terdaftar), dan **Password** (minimal 6 karakter), lalu tekan **Daftar**.
3. Setelah registrasi berhasil, masuk menggunakan email dan password tersebut untuk membuka halaman **Dashboard**.

## Inspeksi & Reset Database Lokal (Opsional)
Database `auth_app.db` otomatis dibuat di dalam perangkat saat aplikasi pertama kali dijalankan. Untuk melihat atau mereset isinya saat pengembangan melalui ADB:

* **Tarik salinan database dari emulator ke folder proyek (untuk dibuka di ekstensi SQLite Viewer VS Code):**
  ```bash
  adb shell "run-as com.example.auth_sqflite cat databases/auth_app.db > /data/local/tmp/auth_app.db"
  adb pull /data/local/tmp/auth_app.db .
  ```

* **Reset data aplikasi / hapus database di emulator:**
  ```bash
  adb shell pm clear com.example.auth_sqflite
  ```