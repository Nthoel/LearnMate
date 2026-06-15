# Panduan Testing Register + SQLite (LearnMate)

Dokumen ini menjelaskan cara menjalankan aplikasi dan mengecek apakah proses **daftar akun** benar-benar tersimpan ke **SQLite**.

---

## 1) Prasyarat

Pastikan sudah terpasang:

- Flutter SDK
- Device Android / Emulator aktif

Cek cepat:

```bash
flutter --version
flutter devices
```

---

## 2) Menjalankan Aplikasi

Dari root project:

```bash
cd learnmate
flutter pub get
flutter run
```

Jika ingin target device tertentu:

```bash
flutter run -d <device_id>
```

---

## 3) Alur Uji Daftar (UI)

Di aplikasi:

1. Dari Splash klik **Mulai**
2. Di Login klik **Daftar**
3. Isi form register:
   - Nama Lengkap
   - Email
   - Password
   - Konfirmasi Password
4. Klik tombol **Daftar**
5. Jika sukses, harus pindah ke halaman **Lengkapi Profil**
6. Isi form profil lalu klik **Simpan**
7. Aplikasi kembali ke halaman Login

> Indikasi awal berhasil: muncul snackbar sukses dan alur navigasi berjalan sesuai langkah di atas.

---

## 4) Uji Validasi Register yang Wajib Dicek

Lakukan skenario berikut:

1. **Email kosong** → harus muncul error validasi
2. **Email tidak valid** (tanpa `@`) → error format email
3. **Password < 6 karakter** → error minimal karakter
4. **Konfirmasi password beda** → error konfirmasi tidak sama
5. **Email sudah terdaftar** → snackbar `Email sudah terdaftar`

---

## 5) Cara Verifikasi Data SQLite Benar-Benar Tersimpan

Project menggunakan `sqflite` dan database lokal dari `app_database.dart`.

## Opsi A — Verifikasi dari Perilaku Login (paling cepat)

Setelah berhasil daftar:

1. Kembali ke Login
2. Masukkan email + password yang baru didaftarkan
3. Klik **Masuk**

Jika muncul snackbar login berhasil dengan nama user, maka insert ke SQLite berhasil.

---

## Opsi B — Tambahkan log debug query (disarankan saat development)

Untuk memastikan isi tabel `users`, bisa tambahkan helper debug sementara di repository/database lalu print hasil query.

Contoh (sementara) di `auth_repository.dart`:

```dart
Future<void> debugPrintUsers() async {
  final db = await AppDatabase.instance.database;
  final rows = await db.query('users', orderBy: 'id DESC');
  debugPrint('USERS => $rows');
}
```

Panggil method ini setelah register sukses atau dari tombol sementara, lalu lihat log terminal `flutter run`.

> Setelah testing selesai, hapus method debug agar kode tetap bersih.

---

## 6) Lokasi Database SQLite di Device

Umumnya file DB berada di sandbox app (`getDatabasesPath()`), nama file mengikuti konfigurasi di `AppDatabase`.

Untuk inspeksi manual (advanced):

- gunakan Android Studio **Device File Explorer**
- buka path data aplikasi
- ambil file `.db`
- cek isi tabel pakai DB Browser for SQLite

---

## 7) Checklist Hasil Uji (Template)

Gunakan checklist ini saat QA:

- [ ] Register dengan data valid berhasil
- [ ] Redirect ke halaman Lengkapi Profil berhasil
- [ ] Simpan profil berhasil
- [ ] Login dengan akun baru berhasil
- [ ] Register email yang sama ditolak
- [ ] Validasi form semua berjalan
- [ ] Tidak ada error di `flutter analyze`

---

## 8) Command Ringkas yang Sering Dipakai

```bash
cd learnmate
flutter pub get
flutter analyze
flutter run
```

Untuk clean build bila perlu:

```bash
flutter clean
flutter pub get
flutter run
```

---

Dokumen ini fokus pada verifikasi fungsional register + persistensi SQLite agar mudah dipakai saat development dan QA manual.
