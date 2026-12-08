# GateLand — Aplikasi Mobile Warga & Pengelola iuran & informasiPerumahan

GateLand adalah sistem pengelolaan perumahan digital terpadu yang dibuat untuk menggantikan pencatatan manual (seperti iuran di spreadsheet dan pengumuman tercecer di grup chat). Sistem ini menghubungkan **Pengurus/Admin** melalui Website Admin dan **Warga** melalui Aplikasi Mobile berbasis Flutter yang tersambung ke satu Backend REST API dan database MySQL yang sama.

Repository ini berisi source code **Aplikasi Mobile Warga (Flutter)** yang merupakan pengembangan final dari purwarupa UTS menjadi sistem fungsional penuh untuk Ujian Akhir Semester (UAS) Pemrograman Mobile — Universitas Brawijaya.

---

## Anggota Kelompok (Joker Team)

| Nama Lengkap             | NIM             |
| :----------------------- | :-------------- |
| **Sabila Rahma Aulia**   | 253140707111120 |
| **Bunga Fienya Rochma**  | 253140707111091 |
| **Clara Tri Dianingsih** | 253140707111112 |

---

## Deskripsi & Tujuan Project

- **Mempermudah Warga:** Warga bisa mengecek tagihan iuran bulanan secara real-time, membayar lewat QRIS atau transfer manual, membaca pengumuman RT/RW, memperbarui data profil hunian, dan bertanya 24 jam lewat asisten AI **Gita**.
- **Mempermudah Pengurus (Admin):** Pengurus dapat membuat tagihan massal atau per blok, memverifikasi pembayaran dan akun warga, menerbitkan pengumuman, serta memantau akses gerbang melalui satu dashboard web yang langsung tersinkronisasi ke aplikasi mobile warga.

---

## Daftar Fitur Utama

### Aplikasi Mobile (Flutter — Portal Warga)

1. **Autentikasi & Keamanan Akun:** Login, Register dengan validasi form, Lupa Kata Sandi dengan pengiriman kode OTP via WhatsApp (Fonnte) maupun Email (Nodemailer), serta penyimpanan sesi login JWT secara lokal di perangkat.
2. **Dashboard Beranda:** Menampilkan ringkasan tagihan iuran aktif dan daftar pengumuman terbaru langsung dari MySQL.
3. **Tagihan, Pembayaran & E-Kwitansi:** Daftar tagihan (Menunggu / Lunas), pembayaran via QRIS otomatis dan Transfer Bank Manual, riwayat pembayaran, serta tampilan E-Kwitansi.
4. **Asisten Virtual AI "Gita":** Chatbot interaktif berbasis Gemini API yang membaca konteks data nyata warga (tagihan, pengumuman, status gerbang) dengan pengamanan data pribadi dan filter anti-halusinasi.
5. **Pusat Notifikasi & Profil Warga:** Notifikasi pengumuman/tagihan serta pengaturan data diri, data hunian, dan upload foto profil ke server (`uploads/profiles/`).

### Ekosistem Terhubung (Repository Lain)

- **Backend API (`gateland-backend`):** `https://github.com/sabilrra/gateland-backend`
- **Dashboard Web Admin (`Gateland-Admin-Website`):** `https://github.com/claraayip/Gateland-Admin-Website`

---

## Arsitektur Sistem & Pemrograman

### 1. Arsitektur Sistem

- **Frontend Mobile:** Flutter (Dart)
- **Frontend Web Admin:** Next.js (TypeScript + Tailwind CSS)
- **Backend:** Express.js (TypeScript) + Prisma ORM + Socket.IO (real-time)
- **Database:** MySQL 8.0 di dalam Docker

### 2. Arsitektur Flutter: MVVM + Repository (Feature-First)

Proyek mobile dipisahkan berdasarkan fitur di dalam `lib/features/` agar tampilan (UI), logika state, dan pengambilan data tidak bercampur di satu file:

```text
lib/
├── main.dart                  # Konfigurasi tema dan rute halaman
├── services/
│   └── api_service.dart       # HTTP client ke REST API & penyimpanan JWT
├── data/
│   └── dummy_data.dart        # Penyimpanan sesi lokal & fallback offline
├── widgets/
│   └── profile_avatar.dart    # Komponen foto profil reusable
└── features/
    ├── auth/                  # models/, repositories/, viewmodels/, views/
    ├── dashboard/             # models/, repositories/, viewmodels/, views/
    ├── billing/               # models/, repositories/, viewmodels/, views/
    ├── chatbot/               # models/, repositories/, viewmodels/, views/
    ├── notification/          # repositories/, viewmodels/, views/
    └── profile/               # repositories/, viewmodels/, views/
```

Alur data berjalan satu arah: **`View (Screen)` -> `ViewModel (ChangeNotifier)` -> `Repository` -> `ApiService` -> `Backend REST API`**.

---

## Database & Teknologi AI

### Struktur Database (MySQL via Prisma ORM)

Database memenuhi 5 kategori struktural yang dilengkapi `@@index` pada kolom query utama:

1. **Pengguna & Peran:** `users` (`ADMIN`, `USER`, `GUARD`)
2. **Data Master:** `gates`, `announcements`
3. **Transaksi & Log Aktivitas:** `bills`, `transactions`, `access_logs`, `otp_codes`
4. **Data Hasil Analisis AI:** `ai_chat_logs` (mencatat kategori pertanyaan, jawaban, model, sumber, dan waktu respons)
5. **Data Log Audit / Observability:** `audit_logs` (mencatat verifikasi admin, perubahan data penting, dan pemblokiran keamanan AI)

### Implementasi AI "Gita" & Keamanan Data

- Menggunakan **Google Gemini API (`@google/genai`)** di sisi backend agar API Key tidak pernah tersimpan di aplikasi Flutter.
- **Minimisasi & Anonimisasi Data Pribadi:** Email, nomor WhatsApp, NIK, dan alamat detail warga disamarkan/tidak dikirim ke server Gemini (hanya nama panggilan & ID anonim).
- **Mitigasi Prompt Injection & Tool Abuse:** Penyaringan kata/pola berbahaya, pembatasan panjang pesan (maks 500 karakter), serta rate limit 15 pesan/menit per pengguna.
- **Mitigasi Hallucination & Fallback:** Prompt dikunci khusus topik perumahan GateLand berbasis data nyata MySQL dengan `temperature: 0.4`, penyaringan output, serta _rule-based fallback_ jika API sedang offline.

---

## Daftar Library / Package (Mobile Flutter)

- `flutter` — Framework UI lintas platform
- `google_fonts` — Tipografi aplikasi (Inter & Plus Jakarta Sans)
- `http` — Komunikasi REST API dengan backend Express.js
- `shared_preferences` — Penyimpanan token JWT & data sesi di memori lokal HP
- `image_picker` — Pemilihan foto profil dari galeri/kamera perangkat
- `cupertino_icons` — Paket ikon tambahan

---

## Panduan Menjalankan Aplikasi

1. Pastikan **Docker Desktop**, **Node.js**, dan **Flutter SDK** sudah terpasang.
2. Jalankan database & backend terlebih dahulu dari repo `gateland-backend`:
   ```bash
   docker compose up -d
   npx prisma db push
   npm run dev
   ```
3. Jalankan aplikasi mobile dari folder repo ini:
   ```bash
   flutter pub get
   flutter run
   ```
   _(Android Emulator otomatis tersambung ke `http://10.0.2.2:3000`, sedangkan iOS Simulator/Web/Desktop ke `http://localhost:3000`)._
4. Untuk membuat file build APK Android:
   ```bash
   flutter build apk --release
   ```
   File hasil build berada di `build/app/outputs/flutter-apk/app-release.apk`.

---

## Ringkasan Hasil Pengujian Sistem

| Kategori Uji              | Skenario                                                                                                         | Hasil                                                        |
| :------------------------ | :--------------------------------------------------------------------------------------------------------------- | :----------------------------------------------------------- |
| Fungsi Utama Web & Mobile | Login Admin/Warga, Dashboard, Tagihan, Pengumuman, Profil                                                        | Berhasil                                                     |
| Integrasi & Sinkronisasi  | Admin buat tagihan/pengumuman di Web -> langsung tampil di Mobile; Warga bayar QRIS -> status terupdate di Admin | Berhasil                                                     |
| Fitur AI (Gita)           | Tanya tagihan pribadi, jadwal sampah, topik luar GateLand, dan percobaan _prompt injection_                      | Berhasil (menjawab sesuai data & memblokir prompt berbahaya) |
| Penanganan Kesalahan      | Password salah, form kosong, OTP salah, koneksi server terputus                                                  | Berhasil (menampilkan pesan error tanpa crash)               |
| Persistensi Data          | Tutup paksa aplikasi & buka kembali setelah login / transaksi                                                    | Berhasil (sesi JWT tersimpan & data aman di MySQL)           |
| Static Analysis           | `flutter analyze`                                                                                                | `No issues found` (0 error)                                  |

---

## Screenshot Aplikasi

- **Mobile App:** Login, Dashboard Warga, Tagihan & Pembayaran QRIS, Chatbot AI Gita, Profil Warga.
- **Dashboard Web Admin:** Login Admin, Statistik & Monitoring Gerbang, Manajemen Penghuni, Iuran & Verifikasi Pembayaran, Pengumuman.

---

## Pembagian Tugas Anggota Kelompok

- **Sabila Rahma Aulia:** Pengembangan arsitektur Backend terpusat (Express.js, Prisma ORM, MySQL, Docker, pemisahan Models, folder Uploads), sistem OTP WhatsApp & Email, sistem Pembayaran QRIS & Transfer Manual, integrasi AI Chatbot Gita beserta keamanan AI & tabel log, integrasi Mobile–Backend, serta implementasi arsitektur MVVM pada Flutter.
- **Clara Tri Dianingsih:** Pengembangan Dashboard Web Admin (Next.js), desain struktur halaman & komponen fitur Web Admin, pengelolaan tampilan data penghuni, pengumuman, dan autentikasi admin.
- **Bunga Fienya Rochma:** Kontribusi desain UI/UX, penyusunan komponen & state conditional di Web Admin, custom hooks, pengujian alur pengguna, dan dokumentasi presentasi.
