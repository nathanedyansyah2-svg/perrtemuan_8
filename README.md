# TUGAS DI PERTEMUAN 10

# Aplikasi Mobile Flutter – Firebase Cloud Messaging & Notification API

Aplikasi mobile berbasis Flutter yang dikembangkan untuk mengimplementasikan Firebase Authentication, Firebase Cloud Messaging (FCM), dan integrasi REST API menggunakan backend Python Flask serta database MySQL.

Aplikasi ini memungkinkan pengguna menerima push notification secara real-time, mengelola profil pribadi, serta melihat riwayat notifikasi yang diterima melalui halaman Kotak Masuk.

Sistem juga dilengkapi Web Admin untuk mengelola pengguna, perangkat, dan pengiriman notifikasi ke perangkat Android yang telah terdaftar.

## 🚀 Features

- **Firebase Authentication** — Login menggunakan email dan password dengan autentikasi Firebase.
- **Firebase Cloud Messaging** — Menerima push notification pada perangkat Android.
- **Notification Detail** — Menampilkan detail notifikasi ketika pengguna membuka notifikasi.
- **Dynamic Notification Icon** — Ikon detail berubah menjadi keranjang belanja ketika menerima kategori `promo`.
- **Topic Subscription** — Subscribe dan unsubscribe topic `kelas`.
- **REST API Integration** — Integrasi aplikasi Flutter dengan backend Python Flask.
- **Automatic User Synchronization** — Sinkronisasi data pengguna secara otomatis ke database MySQL.
- **Device Management** — Registrasi dan penghapusan FCM token perangkat.
- **Profile Management** — Mengubah informasi profil pengguna melalui aplikasi.
- **Notification Inbox** — Menampilkan riwayat notifikasi yang diterima pengguna.
- **Read Notification Status** — Menandai notifikasi sudah dibaca dan menyinkronkan statusnya ke backend.
- **Web Admin Integration** — Pengelolaan pengguna, perangkat, dan pengiriman notifikasi melalui Web Admin.
- **Null Safety** — Penanganan data gambar kosong agar halaman detail tidak mengalami crash.

## 🛠️ Technologies

| Technology               | Description                            |
| ------------------------ | -------------------------------------- |
| Flutter                  | Framework pengembangan aplikasi mobile |
| Dart                     | Bahasa pemrograman                     |
| Firebase Authentication  | Autentikasi pengguna                   |
| Firebase Cloud Messaging | Push notification                      |
| Python Flask             | Backend REST API                       |
| MySQL                    | Database sistem                        |
| HeidiSQL                 | Pengelolaan dan pemeriksaan database   |
| HTTP Package             | Komunikasi REST API                    |
| Ngrok                    | Publikasi backend lokal ke internet    |
| Git & GitHub             | Version control dan repository         |

## 🏗️ System Architecture

Sistem menggunakan arsitektur integrasi antara aplikasi Flutter, Firebase, backend Flask, dan database MySQL.

Alur komunikasi sistem:

1. Pengguna melakukan login melalui aplikasi Flutter menggunakan Firebase Authentication.
2. Firebase menghasilkan Firebase ID Token sebagai identitas autentikasi pengguna.
3. Flutter mengirimkan request ke backend Notification API menggunakan Authorization Bearer.
4. Backend Flask memvalidasi token dan memproses request.
5. Data pengguna dan perangkat disimpan atau diperbarui pada database MySQL.
6. Web Admin digunakan untuk mengirimkan push notification melalui Firebase Cloud Messaging.
7. Notifikasi diterima oleh perangkat Android yang telah terdaftar.
8. Riwayat notifikasi dan status baca disimpan serta dikelola melalui backend.

## 🔐 Login & Automatic Synchronization

Aplikasi belum menyediakan fitur registrasi akun secara mandiri. Akun pengguna dibuat terlebih dahulu melalui Firebase Authentication.

Setelah pengguna berhasil login, aplikasi secara otomatis melakukan sinkronisasi melalui REST API.

Endpoint yang digunakan:

- `POST /api/me/login` — Sinkronisasi informasi pengguna.
- `POST /api/me/devices` — Registrasi FCM token perangkat.

Dengan mekanisme ini, informasi pengguna dan token perangkat akan tersimpan secara otomatis ke database MySQL tanpa perlu memasukkan FCM token secara manual.

Ketika pengguna melakukan logout, aplikasi akan menghapus registrasi perangkat melalui:

- `DELETE /api/me/devices/{token}`

## 👤 Dashboard Profile

Dashboard profil digunakan untuk menampilkan informasi pengguna yang sedang login.

Informasi yang ditampilkan meliputi:

- Foto profil.
- Nama pengguna.
- Email.
- NIM.
- Program studi.
- Angkatan.
- Nomor HP.
- Role pengguna.
- Badge jumlah notifikasi belum dibaca.

Dashboard juga menyediakan menu Ubah Profil dan Kotak Masuk Notifikasi.

### Dashboard Aplikasi

<img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/01b28a6b-1cfd-4f04-a674-f87ac9de4d94" />


## ✏️ Profile Management

Fitur Ubah Profil memungkinkan pengguna memperbarui informasi pribadi secara langsung melalui aplikasi Flutter.

Data yang dapat diubah:

- Nama.
- NIM.
- Program Studi.
- Angkatan.
- Nomor HP.

Perubahan dikirimkan ke backend menggunakan endpoint:

`PUT /api/me`

Backend melakukan validasi terhadap data yang diterima sebelum menyimpannya ke database MySQL.

Apabila terdapat kesalahan, aplikasi akan menampilkan pesan error dari server, misalnya ketika NIM sudah digunakan oleh pengguna lain.

### Bukti Fitur Ubah Profil

**Profil Akun Ilyyas sebelum diisi**

<img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/39890a34-e2c9-4ac1-ba66-00f14de3043f" />


**Profil Sesudah Diisi**

<img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/06a8dd81-b57b-408f-9dfb-77f0ccabef3b" />


## 📲 Firebase Cloud Messaging

Firebase Cloud Messaging digunakan untuk mengirimkan push notification dari Web Admin ke aplikasi Android.

Aplikasi mendukung penerimaan notifikasi dalam tiga kondisi:

- Foreground — Aplikasi sedang dibuka.
- Background — Aplikasi berjalan di latar belakang.
- Terminated — Aplikasi tidak sedang berjalan.

Ketika pengguna mengklik notifikasi, aplikasi akan mengarahkan pengguna ke halaman Detail Notifikasi.

### Bukti Notifikasi Berhasil Masuk ke HP Teman

Pengujian pengiriman notifikasi dilakukan menggunakan beberapa perangkat Android yang telah login dan terdaftar pada backend.

Notifikasi dikirim melalui Web Admin dan berhasil diterima oleh perangkat pengguna.

**1. Notifikasi Dari HP Ilyas**

<img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/2983046b-9f07-47d9-8e71-54a3e1acdce4" />


**2. Notifikasi Dari HP Rani**

<img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/72a96571-581f-43f2-a8be-6cf5f0635231" />


**3. Notifikasi Dari HP Deny**

<img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/3524d272-2c45-45df-b9cf-ada50308ce7d" />


**4. Notifikasi Dari HP Azril**

<img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/2d3b6bb3-55ae-41b8-b0e7-60618d3a5452" />


**5. Notifikasi Dari HP Firlo**

<img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/ae1ee879-283e-48a9-99f0-0adb619ebfea" />


Pengujian ini menunjukkan bahwa sistem pengiriman push notification dapat menjangkau beberapa perangkat Android yang telah terdaftar.

## 📥 Notification Inbox

Fitur Kotak Masuk digunakan untuk menampilkan riwayat notifikasi yang diterima oleh pengguna.

Fitur yang tersedia:

- Menampilkan daftar notifikasi.
- Filter notifikasi belum dibaca.
- Membuka detail notifikasi.
- Menandai notifikasi sebagai sudah dibaca.
- Menandai seluruh notifikasi sebagai sudah dibaca.

Endpoint yang digunakan:

- `GET /api/me/notifications` — Mengambil riwayat notifikasi.
- `PATCH /api/me/notifications/{id}/read` — Menandai satu notifikasi sudah dibaca.
- `PATCH /api/me/notifications/read-all` — Menandai seluruh notifikasi sudah dibaca.

### Bukti Kotak Masuk dan Detail Notifikasi

**Halaman Kotak Masuk**

<img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/67ba0005-bfdf-4a11-9e34-5a1111700938" />


**Detail Notifikasi**

<img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/10eaa652-a1c4-4682-9f5b-eaa569a2da96" />


## 🗄️ MySQL Database Integration

Backend Notification API menggunakan MySQL untuk menyimpan dan mengelola data pengguna, perangkat, serta riwayat notifikasi.

Pemeriksaan database dilakukan menggunakan HeidiSQL.

### Auto Synchronization User

Setelah pengguna berhasil login melalui aplikasi Flutter, data pengguna akan otomatis disinkronisasikan ke tabel `users`.

Data profil yang diperbarui melalui aplikasi juga akan langsung disimpan ke database.

**Bukti Tabel Users MySQL**

<img width="1917" height="715" alt="image" src="https://github.com/user-attachments/assets/94fc0fcd-2f5f-4985-816b-f0929021e623" />


### Device Registration

Setiap perangkat yang berhasil login akan melakukan registrasi FCM token ke backend.

Token perangkat disimpan pada tabel `devices` sehingga Web Admin dapat mengelola perangkat yang telah terdaftar sebagai penerima notifikasi.

**Bukti Tabel Devices MySQL**

<img width="1917" height="715" alt="image" src="https://github.com/user-attachments/assets/f6667968-9fcd-47a2-a66e-2c9c6332d4c8" />


### Notification History

Riwayat notifikasi yang dikirimkan dan diterima pengguna dikelola melalui backend dan disimpan pada database.

**Bukti Tabel Notifications MySQL**

<img width="1917" height="917" alt="image" src="https://github.com/user-attachments/assets/728a43c2-f57a-4f40-8069-2e432b15277a" />


## 🌐 Web Admin Integration

Web Admin digunakan sebagai antarmuka pengelolaan sistem notifikasi.

Fitur Web Admin meliputi:

- Dashboard statistik sistem.
- Pengelolaan data pengguna.
- Pengelolaan perangkat terdaftar.
- Pengiriman push notification.
- Pengiriman notifikasi berdasarkan FCM token maupun topic.
- Pengiriman notifikasi dengan gambar.
- Riwayat pengiriman notifikasi.
- Pemantauan status notifikasi dibaca.

### Bukti Web Admin

**Dashboard Web Admin**

<img width="1911" height="902" alt="image" src="https://github.com/user-attachments/assets/16286ff4-2be8-479a-9923-261e6ebd3c50" />


**Data User**

<img width="1908" height="902" alt="image" src="https://github.com/user-attachments/assets/1d0b2db2-de86-4dd5-8f37-713286ef67b7" />


**Device Terdaftar**

<img width="1915" height="767" alt="image" src="https://github.com/user-attachments/assets/94d5ee8f-7d6b-477b-87c0-e5001e76590f" />


**Riwayat Notifikasi**

<img width="1900" height="818" alt="image" src="https://github.com/user-attachments/assets/2f0b9c98-6c4d-4648-917b-705d3b2d72ae" />


## 🌍 Ngrok Tunneling

Backend Flask yang berjalan secara lokal dapat diakses melalui internet menggunakan Ngrok.

Konfigurasi backend:

- Local Server: `http://localhost:5000`
- Public URL: `https://canning-sandbank-kindness.ngrok-free.dev`
- API Base URL: `https://canning-sandbank-kindness.ngrok-free.dev/api`

Dengan menggunakan Ngrok, aplikasi Flutter pada perangkat Android dapat mengakses backend tanpa harus terhubung ke jaringan WiFi yang sama dengan laptop server.

### Bukti Ngrok Tunneling

<img width="1468" height="742" alt="image" src="https://github.com/user-attachments/assets/fac3a9f6-9d82-4914-80b1-5ac8355f9b36" />


## 📚 API Endpoints

| Method | Endpoint                          | Description           |
| ------ | --------------------------------- | --------------------- |
| POST   | `/api/me/login`                   | Sinkronisasi user     |
| POST   | `/api/me/devices`                 | Registrasi device     |
| DELETE | `/api/me/devices/{token}`         | Menghapus device      |
| PUT    | `/api/me`                         | Memperbarui profil    |
| GET    | `/api/me/notifications`           | Mengambil notifikasi  |
| PATCH  | `/api/me/notifications/{id}/read` | Menandai sudah dibaca |
| PATCH  | `/api/me/notifications/read-all`  | Menandai semua dibaca |

Seluruh endpoint pengguna menggunakan autentikasi Firebase ID Token melalui header:

`Authorization: Bearer <Firebase ID Token>`


## ▶️ How to Run

### Cara 1 – Install APK

1. Download APK melalui GitHub Releases.
2. Install APK pada perangkat Android.
3. Pastikan izin instalasi aplikasi dari sumber eksternal telah diberikan jika diperlukan.
4. Buka aplikasi.
5. Login menggunakan akun Firebase Authentication yang telah dibuat.
6. Setelah login, aplikasi akan melakukan sinkronisasi user dan FCM token secara otomatis.

### Cara 2 – Run from Source Code

Clone repository:

```bash
git clone https://github.com/USERNAME/REPOSITORY.git
```

Masuk ke folder proyek:

```bash
cd NAMA_FOLDER_PROJECT
```

Install dependencies:

```bash
flutter pub get
```

Pastikan file konfigurasi Firebase tersedia di:

```text
android/app/google-services.json
```

Jalankan aplikasi:

```bash
flutter run --dart-define=API_BASE_URL=https://canning-sandbank-kindness.ngrok-free.dev/api
```

Pastikan backend Flask dan Ngrok sedang aktif agar aplikasi dapat terhubung ke Notification API.

## 📌 Notes

- Akun pengguna harus dibuat terlebih dahulu melalui Firebase Authentication.
- Backend harus berjalan agar fitur sinkronisasi profil dan kotak masuk dapat digunakan.
- URL Ngrok harus sesuai dengan alamat backend yang sedang aktif.
- FCM token akan terdaftar otomatis ketika pengguna berhasil login.
- Jangan membagikan Firebase service account, API key privat, password database, atau kredensial backend ke repository publik.

---

**Developed as part of Flutter Mobile Application Development & Firebase Cloud Messaging Implementation.**
