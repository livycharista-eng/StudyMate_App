# StudyMate 📚

**Aplikasi Manajemen Tugas Akademik yang Cerdas**

StudyMate merupakan aplikasi mobile yang dirancang untuk membantu mahasiswa mengelola aktivitas akademik, menyusun jadwal perkuliahan, memantau tugas, serta membangun kebiasaan belajar yang lebih produktif dalam satu platform.

## Fitur

### 1. Home (Beranda)
- Melihat jadwal perkuliahan hari ini.
- Memantau tenggat waktu tugas yang akan datang.
- Melihat perkembangan penyelesaian tugas akademik.

### 2. Manajemen Tugas
- Menambahkan, mengubah, dan menghapus tugas.
- Mengatur deskripsi, mata kuliah, dan tenggat waktu tugas.
- Menentukan tingkat prioritas tugas.
- Menandai tugas yang telah selesai.

### 3. Manajemen Jadwal
- Mengatur jadwal perkuliahan mingguan.
- Menambahkan nama mata kuliah, ruangan, dan waktu perkuliahan.
- Melihat jadwal kegiatan akademik.

### 4. Study Timer
- Menggunakan timer belajar berbasis metode Pomodoro.
- Sesi belajar selama 25 menit.
- Istirahat singkat selama 5 menit.
- Istirahat panjang selama 15 menit.
- Menyediakan fitur pause, resume, stop, dan reset timer.

### 5. Statistik Belajar
- Mencatat sesi belajar yang telah diselesaikan.
- Melihat aktivitas belajar harian dan mingguan.
- Memantau perkembangan aktivitas belajar.

### 6. Profil
- Mengelola informasi profil pengguna.
- Mengubah foto profil.
- Keluar dari akun.

## Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Flutter | Framework pengembangan aplikasi mobile |
| Dart | Bahasa pemrograman |
| Provider | Manajemen state aplikasi |
| Firebase Authentication | Autentikasi pengguna |
| Cloud Firestore | Penyimpanan data berbasis cloud |
| Hive | Penyimpanan data lokal |
| Image Picker | Pemilihan foto profil |
| Path Provider | Pengelolaan file lokal |
| Poppins | Tipografi aplikasi |

## Arsitektur Aplikasi

StudyMate menggunakan pendekatan arsitektur MVVM (*Model-View-ViewModel*) yang dikombinasikan dengan Repository Pattern untuk memisahkan tampilan antarmuka, logika aplikasi, dan pengelolaan data.

- **Model:** Merepresentasikan data yang digunakan dalam aplikasi.
- **View:** Menampilkan antarmuka yang berinteraksi dengan pengguna.
- **ViewModel:** Mengelola logika aplikasi dan state antarmuka.
- **Repository:** Mengatur proses pengambilan dan pengelolaan data.
- **Services:** Menangani integrasi dengan layanan seperti Firebase dan penyimpanan lokal.

## Panduan Instalasi

### Persyaratan
- Flutter SDK
- Dart SDK
- Android Studio atau Visual Studio Code
- Konfigurasi proyek Firebase

### Langkah Instalasi

1. Clone repository berikut:

   ```bash
   git clone https://github.com/YOUR-USERNAME/YOUR-REPOSITORY.git
   ```

2. Masuk ke direktori proyek:

   ```bash
   cd studymate
   ```

3. Instal seluruh dependencies:

   ```bash
   flutter pub get
   ```

4. Konfigurasikan Firebase sesuai lingkungan pengembangan jika diperlukan.

5. Jalankan aplikasi:

   ```bash
   flutter run
   ```

## Akun Demo

Gunakan akun berikut untuk mencoba aplikasi StudyMate:

| Informasi | Keterangan |
|---|---|
| Email | student@mail.com |
| Password | omahti2026 |

Akun tersebut disediakan khusus untuk keperluan demonstrasi aplikasi.

## Download APK

Versi APK release StudyMate dapat diunduh melalui tautan berikut:

**[Download StudyMate APK](https://drive.google.com/file/d/1MVf9En1YU9KtPzP6JeJAIQud8BZN-A37/view?usp=drive_link)**

## Video Demo

**[Tonton Video Demo StudyMate](https://drive.google.com/file/d/1rxgElS3Jv4MOLftIlAiRUzl4ddL-wLCp/view?usp=sharing)**

## Dokumentasi Slicing UI

**[Lihat Dokumentasi Slicing UI](https://drive.google.com/file/d/1boDZW1cic2hp0aIoH4T4CelrXFrhTmu7/view?usp=drive_link)**

## Keterbatasan Aplikasi

- Belum tersedia fitur notifikasi otomatis (*push notifications*).
- Foto profil disimpan secara lokal pada perangkat.
- Sinkronisasi data ketika aplikasi digunakan secara offline masih terbatas.
- Statistik belajar masih dapat dikembangkan dengan analisis yang lebih mendalam.

## Pengembang

Dikembangkan sebagai bagian dari **OmahTI Recruitment 2026/2027**.

---

*Belajar lebih terarah, kelola aktivitas dengan lebih baik, dan manfaatkan setiap sesi belajar secara maksimal.*
