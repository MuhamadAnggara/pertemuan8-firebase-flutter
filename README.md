# 📱 Aplikasi Mobile — Firebase Auth, FCM Push Notification, REST API & Fitur Chat

Aplikasi mobile Flutter bertema hijau ala WhatsApp yang mengintegrasikan **Firebase Authentication**, **Firebase Cloud Messaging (FCM)**, **Backend REST API (Python Flask + MySQL)** melalui panel admin **Notifikasi Cihuyy**, serta **Fitur Chat Real-Time**.

---

## 👤 Identitas Mahasiswa

| Field | Keterangan |
| :--- | :--- |
| **Nama** | Muhamad Anggara Nurzati Arief Wijak Hidayah |
| **NIM** | `1124160219` |
| **Kelas** | `TI24PSE1` |
| **Program Studi** | Teknik Informatika (Angkatan 2024) |
| **Repository Backend** | [Latihan-010-Aplikasi-Mobile (Notifikasi Cihuyy)](https://github.com/MuhamadAnggara/Latihan-010-Aplikasi-Mobile) |
| **Release APK Terbaru** | [Download `app-release.apk` (Release v3 — Latest)](https://github.com/MuhamadAnggara/pertemuan8-firebase-flutter/releases/tag/v3) |
| **Release Sebelumnya** | [Release v2 (Integrasi REST API & Notifikasi)](https://github.com/MuhamadAnggara/pertemuan8-firebase-flutter/releases/tag/v2) |

---

## ✨ Penjelasan Fitur & Alur Aplikasi

### 1. Halaman Login (Firebase Authentication)
- Pengguna masuk menggunakan akun **Email & Password** yang terdaftar di Firebase Authentication (`FirebaseAuth`).
- Dilengkapi validasi input form dan penanganan pesan error autentikasi secara informatif.
- Setelah login berhasil, aplikasi mengambil **Firebase ID Token** yang dikirim secara otomatis sebagai `Authorization: Bearer <token>` pada setiap permintaan ke REST API backend untuk verifikasi keamanan.

### 2. Halaman Dashboard Pengguna (Tampilan Baru — Release v3)
- Menggunakan tema hijau global ala WhatsApp (`ThemeData`) dengan **sapaan pengguna**, **kartu Chat** (+ badge pesan belum dibaca), kartu **Statistik** (pesan & notifikasi baru), **Aktivitas Terbaru** (gabungan chat + notifikasi yang bisa langsung diketuk), serta **Aksi Cepat** (*Ubah Profil*, *Kotak Masuk*, *Chat Baru*, *Tandai Dibaca*).
- Secara otomatis menyinkronkan profil (`POST /api/me/login`) dan mendaftarkan **FCM Token** perangkat ke backend (`POST /api/me/devices`).
- Menu **Info (`ⓘ`)** di AppBar menyimpan ringkasan akun, informasi teknis **FCM Token**, serta tombol **Logout**.

### 3. Fitur Chat Real-Time ala WhatsApp (Release v3)
- **Daftar Percakapan (`ChatListScreen`):** Menampilkan daftar obrolan aktif, pesan terakhir, status centang, waktu, badge belum dibaca, pull-to-refresh, serta fitur **pencarian lokal** nama/isi pesan.
- **Pilih Kontak (`ContactsScreen`):** Menampilkan daftar user aktif selain diri sendiri (`GET /api/me/contacts`) dengan pencarian *debounce* 400 ms dan memulai/membuka obrolan (`POST /api/me/chats`).
- **Ruang Chat (`ChatRoomScreen`):**
  - Latar ruang chat bermotif kampus (`ChatBackground`) dan gelembung pesan berekor (`BubblePainter`) menggunakan `CustomPainter`.
  - **Optimistic UI & Idempotensi (`client_id`):** Pesan langsung tampil (`🕓`) dan aman dikirim ulang (`⚠️`) tanpa duplikasi di server.
  - **Status Centang Otomatis:** `✓` (terkirim ke server), `✓✓` abu-abu (sampai di HP penerima), dan `✓✓` biru (dibaca penerima melalui `PATCH /api/me/chats/<id>/read` + push data-only `chat_read`).
  - **Real-Time Hybrid:** Kombinasi **FCM Push Notification** + **Polling 5 detik** (`?after_id=`) serta pagination scroll ke atas (`?before_id=`).
  - **Status Online & Tombol Telepon:** Menampilkan status **`Online`** atau **`terakhir dilihat ...`** dari `users.last_seen_at`, info kontak, dan tombol telepon menggunakan `url_launcher` (`tel:`).

### 4. Halaman Ubah Profil (`ProfileScreen`)
- Memungkinkan pengguna memperbarui data profil pribadi (Nama, NIM, Program Studi, Angkatan, No. HP) langsung dari aplikasi mobile melalui endpoint `PUT /api/me`.

### 5. Kotak Masuk & Tracking Status Dibaca (`InboxScreen`)
- Menampilkan seluruh riwayat notifikasi dari server (`GET /api/me/notifications`).
- Saat notifikasi diketuk, aplikasi membuka detail pesan dan memanggil `PATCH /api/me/notifications/<id>/read` sehingga counter status **dibaca** pada halaman **Riwayat** di Web Admin otomatis bertambah.

### 6. Push Notification 3 Skenario (`NotificationService`)
- Menggunakan `firebase_messaging` dan `flutter_local_notifications` dengan channel prioritas tinggi (`high_importance_channel`).
- Mendukung kondisi **Foreground**, **Background**, dan **Terminated**: notifikasi biasa membuka `NotificationDetailScreen`, sedangkan notifikasi chat (`type: "chat"`) langsung membuka `ChatRoomScreen` (tanpa pop-up jika ruang chat tersebut sedang aktif dibuka).

---

## 📂 Struktur Proyek

```text
login_firebase/
├── android/                            # Konfigurasi Android (minSdk 24, FCM channel, queries tel:)
├── lib/
│   ├── api/
│   │   ├── api_config.dart             # Konfigurasi base URL REST API
│   │   └── api_service.dart            # HTTP client + Bearer Token (Profil, Notif, & Chat)
│   ├── models/
│   │   ├── activity.dart               # Model Aktivitas Terbaru (gabungan chat + notifikasi)
│   │   ├── app_notification.dart       # Model data notifikasi & status dibaca
│   │   ├── chat.dart                   # Model ChatUser, ChatMessage, Conversation, & centang
│   │   └── user_profile.dart           # Model data profil pengguna
│   ├── screens/
│   │   ├── chat_list_screen.dart       # Daftar percakapan + pencarian lokal
│   │   ├── chat_room_screen.dart       # Ruang chat + status online + tombol telepon
│   │   ├── contacts_screen.dart        # Cari kontak & mulai chat baru
│   │   ├── dashboard_screen.dart       # Halaman utama (Dashboard ala WhatsApp)
│   │   ├── inbox_screen.dart           # Halaman kotak masuk notifikasi
│   │   └── profile_screen.dart         # Halaman edit profil mahasiswa
│   ├── utils/
│   │   └── chat_format.dart            # Format jam, tanggal Indonesia, & status online
│   ├── widgets/
│   │   ├── chat_background.dart        # Latar ruang chat bermotif (CustomPainter)
│   │   ├── chat_widgets.dart           # Warna, avatar pastel, centang, & gelembung berekor
│   │   └── dashboard_widgets.dart      # Komponen kartu, statistik, & aksi cepat Dashboard
│   ├── fcm_token_card.dart             # Kartu tampilan & salin FCM Token
│   ├── firebase_options.dart           # Konfigurasi Firebase project
│   ├── login_screen.dart               # Halaman Login Firebase Auth
│   ├── main.dart                       # Entry point aplikasi & tema hijau global
│   ├── notification_detail_screen.dart # Halaman detail pesan & payload notifikasi
│   ├── notification_service.dart       # Handler FCM 3 skenario & routing notifikasi chat
│   └── user_info_screen.dart           # Tampilan info pengguna & token
├── screenshots/                        # Dokumentasi bukti pengujian multi-device & Web Admin
├── test/
│   ├── chat_test.dart                  # 11 unit & widget test fitur chat
│   └── widget_test.dart                # Unit test model profil & notifikasi
└── pubspec.yaml                        # Daftar dependensi Flutter
```

---

## 🛠️ Prasyarat & Cara Menjalankan

### Dependensi Utama
- `firebase_core` & `firebase_auth`
- `firebase_messaging` & `flutter_local_notifications`
- `http`
- `url_launcher`

### Menjalankan Aplikasi & Test
```bash
flutter pub get
flutter test
flutter run
```

### Build & Download Release APK
```bash
flutter build apk --release
```
Hasil build APK tersimpan di `build/app/outputs/flutter-apk/app-release.apk` dan telah dipublikasikan pada halaman **[GitHub Releases v3 (Latest)](https://github.com/MuhamadAnggara/pertemuan8-firebase-flutter/releases/tag/v3)**.

---

## 📸 Bukti Pengujian Multi-Device (6 Perangkat Teman Kelas)

Pengujian dilakukan dengan membagikan file **`app-release.apk`** kepada **6 rekan kelas** untuk melakukan login, memperbarui profil, menerima notifikasi push dari Web Admin **Notifikasi Cihuyy**, serta membuka pesan agar status terbaca tercatat di server.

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
<img src="screenshots/riwayat.png" width="780" alt="Web Admin Riwayat Notifikasi Dibaca" />