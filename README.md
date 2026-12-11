# 📱 Aplikasi Mobile — Firebase Auth, FCM Push Notification & Integrasi REST API

Aplikasi mobile Flutter yang mengintegrasikan **Firebase Authentication**, **Firebase Cloud Messaging (FCM)**, serta **Backend REST API (Python Flask + MySQL)** melalui panel admin **Notifikasi Cihuyy**.

---

## 👤 Identitas Mahasiswa

| Field | Keterangan |
| :--- | :--- |
| **Nama** | Muhamad Anggara Nurzati Arief Wijak Hidayah |
| **NIM** | `1124160219` |
| **Kelas** | `TI24PSE1` |
| **Program Studi** | Teknik Informatika (Angkatan 2024) |
| **Repository Backend** | [Latihan-010-Aplikasi-Mobile (Notifikasi Cihuyy)](https://github.com/MuhamadAnggara/Latihan-010-Aplikasi-Mobile) |
| **Release APK** | [Download `app-release.apk` (Release v2)](https://github.com/MuhamadAnggara/pertemuan8-firebase-flutter/releases/tag/v2) |

---

## ✨ Penjelasan Fitur & Alur Aplikasi

### 1. Halaman Login (Firebase Authentication)
- Pengguna masuk menggunakan akun **Email & Password** yang terdaftar di Firebase Authentication (`FirebaseAuth`).
- Dilengkapi validasi input form dan penanganan pesan error autentikasi secara informatif.
- Setelah login berhasil, aplikasi mengambil **Firebase ID Token** yang dikirim secara otomatis sebagai `Authorization: Bearer <token>` pada setiap permintaan ke REST API backend untuk verifikasi keamanan.

### 2. Halaman Dashboard Pengguna
- Menampilkan ringkasan identitas mahasiswa yang dimuat langsung dari database MySQL melalui endpoint `GET /api/me` (Nama, Email, NIM, Program Studi, Angkatan, No. HP, dan Role).
- Secara otomatis mendaftarkan **FCM Token** perangkat ke backend (`POST /api/devices`) sehingga perangkat langsung muncul sebagai device aktif di Web Admin **Notifikasi Cihuyy**.
- Menyediakan navigasi cepat ke menu **Ubah Profil**, **Kotak Masuk** (lengkap dengan badge indikator jumlah pesan belum dibaca), serta informasi teknis **FCM Token**.

### 3. Halaman Ubah Profil (`ProfileScreen`)
- Memungkinkan pengguna memperbarui data profil pribadi (Nama, NIM, Program Studi, Angkatan, No. HP) langsung dari aplikasi mobile.
- Perubahan dikirim melalui endpoint `PUT /api/me` dan tersimpan secara real-time di database backend.

### 4. Kotak Masuk & Tracking Status Dibaca (`InboxScreen`)
- Menampilkan seluruh riwayat notifikasi yang pernah dikirim oleh admin melalui endpoint `GET /api/notifications`.
- Setiap kali pengguna mengetuk notifikasi (baik dari tray HP maupun dari Kotak Masuk), aplikasi membuka halaman detail pesan dan memanggil `PATCH /api/notifications/<id>/read` sehingga counter status **dibaca** pada halaman **Riwayat** di Web Admin otomatis bertambah.

### 5. Push Notification 3 Skenario (`NotificationService`)
- Menggunakan `firebase_messaging` dan `flutter_local_notifications` dengan channel prioritas tinggi (`high_importance_channel`).
- Mendukung penerimaan notifikasi pada 3 kondisi aplikasi:
  - **Foreground** (aplikasi sedang dibuka): ditampilkan sebagai heads-up notification lokal.
  - **Background** (aplikasi di-minimize): tampil di notification tray Android dan membuka detail saat diketuk.
  - **Terminated** (aplikasi ditutup total): tetap diterima oleh sistem Android dan langsung menuju halaman detail saat notifikasi diklik.

### 6. Koneksi Backend REST API & ngrok
- Terhubung ke backend Flask (`notification_api`) menggunakan `ApiService` (`lib/api/api_service.dart`) melalui domain publik **ngrok** agar aplikasi dapat diuji secara langsung oleh perangkat lain di jaringan internet yang berbeda.

---

## 📂 Struktur Proyek

```text
login_firebase/
├── android/                          # Konfigurasi Android (minSdk 24, FCM channel, permissions)
├── lib/
│   ├── api/
│   │   ├── api_config.dart           # Konfigurasi base URL REST API
│   │   └── api_service.dart          # HTTP client + Bearer Token Firebase
│   ├── models/
│   │   ├── app_notification.dart     # Model data notifikasi & status dibaca
│   │   └── user_profile.dart         # Model data profil pengguna
│   ├── screens/
│   │   ├── dashboard_screen.dart     # Halaman utama (ringkasan profil & menu)
│   │   ├── inbox_screen.dart         # Halaman kotak masuk notifikasi
│   │   └── profile_screen.dart       # Halaman edit profil mahasiswa
│   ├── fcm_token_card.dart           # Kartu tampilan & salin FCM Token
│   ├── firebase_options.dart         # Konfigurasi Firebase project
│   ├── main.dart                     # Entry point aplikasi & halaman Login
│   ├── notification_detail_screen.dart # Halaman detail pesan & payload notifikasi
│   ├── notification_service.dart     # Handler FCM Foreground/Background/Terminated
│   └── user_info_screen.dart         # Tampilan info pengguna & token
├── screenshots/                      # Dokumentasi bukti pengujian multi-device
├── test/
│   └── widget_test.dart              # Unit/widget test
└── pubspec.yaml                      # Daftar dependensi Flutter
```

---

## 🛠️ Prasyarat & Cara Menjalankan

### Dependensi Utama
- `firebase_core` & `firebase_auth`
- `firebase_messaging` & `flutter_local_notifications`
- `http`

### Menjalankan Aplikasi (Development)
```bash
flutter pub get
flutter run
```

### Build Release APK
```bash
flutter build apk --release
```
Hasil build APK tersimpan di `build/app/outputs/flutter-apk/app-release.apk` dan telah dipublikasikan pada halaman **[GitHub Releases v2](https://github.com/MuhamadAnggara/pertemuan8-firebase-flutter/releases/tag/v2)**.

---

## 📸 Bukti Pengujian Multi-Device (6 Perangkat Teman Kelas)

Pengujian dilakukan dengan membagikan file **`app-release.apk`** (Release v2) kepada **6 rekan kelas** untuk melakukan login, memperbarui profil, menerima notifikasi push dari Web Admin **Notifikasi Cihuyy**, serta membuka pesan agar status terbaca tercatat di server.

### Device 1 — Azriel
| Bukti 1 | Bukti 2 |
| :---: | :---: |
| <img src="screenshots/Azriel1.png" width="230" alt="Azriel 1" /> | <img src="screenshots/Azriel2.png" width="230" alt="Azriel 2" /> |

### Device 2 — Deny
| Bukti 1 | Bukti 2 | Bukti 3 |
| :---: | :---: | :---: |
| <img src="screenshots/deny1.png" width="210" alt="Deny 1" /> | <img src="screenshots/Deny2.png" width="210" alt="Deny 2" /> | <img src="screenshots/deny3.png" width="210" alt="Deny 3" /> |

### Device 3 — Ilyas
| Bukti 1 | Bukti 2 | Bukti 3 |
| :---: | :---: | :---: |
| <img src="screenshots/Ilyas1.png" width="210" alt="Ilyas 1" /> | <img src="screenshots/Ilyas2.png" width="210" alt="Ilyas 2" /> | <img src="screenshots/Ilyas3.png" width="210" alt="Ilyas 3" /> |

### Device 4 — Pirlo
| Bukti 1 | Bukti 2 |
| :---: | :---: |
| <img src="screenshots/Pir1.png" width="230" alt="Pirlo 1" /> | <img src="screenshots/Pir2.png" width="230" alt="Pirlo 2" /> |

### Device 5 — Ilham Muttaqim
| Bukti 1 | Bukti 2 | Bukti 3 |
| :---: | :---: | :---: |
| <img src="screenshots/qin1.png" width="210" alt="Ilham 1" /> | <img src="screenshots/qin2.png" width="210" alt="Ilham 2" /> | <img src="screenshots/qin3.png" width="210" alt="Ilham 3" /> |

### Device 6 — Rafly
| Bukti 1 | Bukti 2 |
| :---: | :---: |
| <img src="screenshots/Raply1.png" width="230" alt="Rafly 1" /> | <img src="screenshots/Rafly2.png" width="230" alt="Rafly 2" /> |

---

## 🌐 Bukti Web Admin (Data User & Riwayat Notifikasi Dibaca)

Bukti dari panel **Web Admin Notifikasi Cihuyy** bahwa ke-6 akun teman kelas telah terdaftar bersama device FCM aktif, serta notifikasi yang dikirim berhasil **diterima dan dibaca (`1/1`)** oleh masing-masing pengguna.

### Data User & Device Aktif
| Data User (Bagian 1) | Data User (Bagian 2) |
| :---: | :---: |
| <img src="screenshots/Datauser1.png" width="420" alt="Web Admin Data User 1" /> | <img src="screenshots/Datauser2.png" width="420" alt="Web Admin Data User 2" /> |

### Riwayat Pengiriman & Status Dibaca
<img src="screenshots/Riwayat.png" width="780" alt="Web Admin Riwayat Notifikasi Dibaca" />