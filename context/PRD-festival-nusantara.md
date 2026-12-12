# PRD — Festival Nusantara

Aplikasi katalog festival dan tradisi budaya Indonesia berbasis Flutter.

| | |
| --- | --- |
| Mata kuliah | Pemrograman Aplikasi Bergerak 1 (PAB1) |
| Kelompok | Kelompok 4 |
| Versi dokumen | 0.1 (draf awal) |
| Status | Draf, perlu disepakati kelompok |
| Acuan materi | Repo `modul-belajar-wisata-candi` (Materi 1–13, Praktikum Modul 1–10) |

**Anggota**

| No | Nama | NIM |
| --- | --- | --- |
| 1 | Dzikri Cahayadi Alamsyah | 2428240126 |
| 2 | Aldi Wijaya | 2428240162 |
| 3 | Adit Yudha Pratama | 2428240163 |
| 4 | M Dzaky Abdurrahman | 2428240148 |
| 5 | Abi Ath Thaariq R | 2428240161 |

> **Catatan jujur tentang dokumen ini.** Saya tidak tahu rubrik penilaian, tenggat, dan batasan dosen. Bagian yang saya asumsikan ditandai **[ASUMSI]** dan dikumpulkan di bagian 14. Cek dulu ke dosen sebelum mengunci scope.

---

## 1. Ringkasan

Festival Nusantara adalah aplikasi mobile yang menampilkan daftar festival dan upacara adat di berbagai daerah Indonesia: nama, lokasi, waktu pelaksanaan, jenis, sejarah singkat, dan galeri foto. Pengguna dapat mencari, memfilter berdasarkan kategori, membuat akun, dan menyimpan festival favorit yang tetap tersimpan setelah aplikasi ditutup.

Aplikasi ini sengaja berdekatan dengan struktur proyek praktikum Wisata Candi, karena itu materi yang sudah diajarkan dan bisa dipertanggungjawabkan. Kelompok harus **menunjukkan pemahaman sendiri**, bukan menyalin: lihat bagian 12.

## 2. Latar belakang dan masalah

- Informasi festival budaya tersebar di banyak situs dan media sosial, sering tanpa ringkasan yang rapi dan tanpa informasi waktu pelaksanaan.
- Banyak orang hanya mengenal beberapa festival populer, padahal Indonesia punya ratusan tradisi lokal.
- Dari sisi akademik: tugas ini perlu mendemonstrasikan penguasaan widget dasar, layout (GridView/ListView), navigasi, input dan validasi, penyimpanan lokal, serta otentikasi sederhana dengan enkripsi.

**Masalah yang diselesaikan:** pengguna tidak punya satu tempat ringkas untuk menemukan festival budaya berdasarkan nama, daerah, atau kategori, dan menyimpan yang ingin mereka kunjungi.

## 3. Tujuan dan non-tujuan

### Tujuan

1. Menyediakan katalog minimal 10 festival dengan data dan foto yang akurat.
2. Pencarian real-time dan filter kategori.
3. Akun lokal (Sign Up / Sign In) dengan data terenkripsi AES.
4. Favorit yang persisten per akun.
5. Seluruh anggota mampu menjelaskan alur dan kode setiap fitur.

### Non-tujuan (sengaja tidak dikerjakan)

- Backend, API, atau database online.
- Pembelian tiket, pembayaran, atau booking.
- Peta interaktif, GPS, atau notifikasi.
- Multi-bahasa.
- Autentikasi produksi (lihat catatan keamanan di bagian 8.4).

## 4. Pengguna sasaran

| Persona | Kebutuhan | Pain point |
| --- | --- | --- |
| **Wisatawan domestik**, 20–35 tahun | Tahu festival apa yang ada di daerah tujuan | Info terpencar, tidak tahu kapan acara berlangsung |
| **Mahasiswa / pelajar** | Bahan referensi budaya yang ringkas | Sumber panjang dan tidak terstruktur |
| **Penggemar budaya** | Menyimpan daftar festival incaran | Tidak ada fitur simpan di situs informasi biasa |

Penguji nyata untuk tugas ini adalah dosen dan teman sekelas yang menjalankan aplikasi di emulator atau HP.

## 5. Ruang lingkup fitur

Prioritas memakai MoSCoW. **Must** wajib selesai sebelum fitur lain dikerjakan.

| ID | Fitur | Prioritas | Materi pendukung |
| --- | --- | --- | --- |
| F1 | Katalog festival (grid 2 kolom) | Must | Materi 8, Modul 3 |
| F2 | Detail festival (header, info, deskripsi, galeri) | Must | Materi 3, Modul 2 |
| F3 | Pencarian real-time | Must | Materi 7, Modul 4 |
| F4 | Navigasi 4 tab + rute bernama | Must | Materi 9, Modul 7 |
| F5 | Sign Up dengan validasi password | Must | Materi 5 dan 11, Modul 6 |
| F6 | Sign In dengan dekripsi AES | Must | Materi 13, Modul 8 |
| F7 | Profil (lihat data, ubah nama, Sign Out) | Must | Materi 4, Modul 5 dan 8 |
| F8 | Favorit persisten per akun | Must | Materi 12, Modul 9 |
| F9 | Hero animation | Should | Modul 10 |
| F10 | Filter kategori (chip) di Search | Should | Materi 10 |
| F11 | Urut/filter berdasarkan bulan pelaksanaan | Could | — |
| F12 | Tema gelap | Could | Materi 5 (ThemeData) |
| F13 | Migrasi state ke Provider | Could | Materi 6 |

> **Kenapa F10 jadi pembeda.** Wisata Candi hanya mencari berdasarkan nama/lokasi. Filter kategori membuat proyek ini bukan sekadar ganti data. Ini juga alasan fitur itu masuk Should, bukan dihapus.

### 5.1 User story dan kriteria penerimaan

**F1 Katalog**
- Sebagai pengguna, saya melihat semua festival dalam grid agar bisa menjelajah.
- Diterima jika: ≥10 kartu tampil 2 kolom; tiap kartu memuat foto, nama, kategori; bisa digulir tanpa error overflow; ketuk kartu membuka detail.

**F2 Detail**
- Sebagai pengguna, saya melihat info lengkap satu festival.
- Diterima jika: tampil foto utama, tombol kembali, nama, lokasi, waktu pelaksanaan, kategori, deskripsi, galeri horizontal; halaman bisa digulir; foto jaringan gagal dimuat → tampil ikon error, bukan crash.

**F3 Pencarian**
- Sebagai pengguna, saya mengetik kata kunci dan daftar langsung tersaring.
- Diterima jika: filter berdasarkan nama dan lokasi, tidak peka huruf besar/kecil; tombol hapus (X) muncul hanya saat ada teks; hasil kosong menampilkan pesan "tidak ditemukan"; ketuk hasil membuka detail.

**F4 Navigasi**
- Diterima jika: 4 tab (Home, Search, Favorite, Profile) berpindah mulus; rute `/signin` dan `/signup` bisa dibuka dari mana pun yang relevan.

**F5 Sign Up**
- Sebagai pengguna baru, saya mendaftar dengan nama, username, password.
- Diterima jika: password ditolak bila kurang dari 8 karakter atau tidak memuat huruf besar, huruf kecil, angka, dan karakter khusus; pesan error tampil di bawah kolom; field kosong ditolak; setelah berhasil diarahkan ke Sign In.

**F6 Sign In**
- Diterima jika: kredensial benar → status login tersimpan dan kembali ke layar utama; salah → pesan "Nama pengguna atau kata sandi salah"; belum terdaftar → pesan yang jelas.

**F7 Profil**
- Diterima jika: belum login → data kosong + tombol Sign In; sudah login → username, nama, jumlah favorit tampil; ubah nama tersimpan permanen; Sign Out menghapus status login.

**F8 Favorit**
- Diterima jika: belum login → ikon hati mengarahkan ke Sign In; sudah login → ikon berubah merah dan tetap setelah aplikasi ditutup-buka; tab Favorite menampilkan daftar yang tepat dan ter-refresh setelah kembali dari detail; jumlah di Profil sinkron.

## 6. Struktur layar dan alur

```text
MainScreen (BottomNavigationBar)
├── Tab 1  HomeScreen        → grid festival ──► DetailScreen
├── Tab 2  SearchScreen      → cari + filter ──► DetailScreen
├── Tab 3  FavoriteScreen    → daftar favorit ─► DetailScreen
└── Tab 4  ProfileScreen     → Sign In / Sign Out
                                   │
                           /signin ◄──► /signup
```

**Alur utama (happy path):**
1. Buka aplikasi → Home → ketuk festival → Detail.
2. Tekan hati saat belum login → diarahkan ke Sign In → belum punya akun → Sign Up → kembali ke Sign In → login.
3. Buka detail lagi → tekan hati → Favorite menampilkan item itu → Profil menampilkan jumlah favorit.

**Alur tepi yang harus ditangani:**
- Login dengan username yang belum pernah didaftarkan.
- Sign Out lalu buka tab Favorite.
- Tidak ada internet saat membuka galeri.
- Pencarian tanpa hasil.

## 7. Data

### 7.1 Model

```dart
class Festival {
  final String name;
  final String location;       // "Kota/Kabupaten, Provinsi"
  final String time;           // teks bebas, mis. "Februari–Maret (tiap tahun)"
  final String category;       // Adat, Seni, Kuliner, Keagamaan, Olahraga Tradisional
  final String description;
  final String imageAsset;     // gambar utama, lokal di images/
  final List<String> imageUrls; // galeri (URL) atau aset lokal tambahan
  final String imageCredit;    // atribusi foto
  bool isFavorite;
  // constructor: required semua kecuali isFavorite = false
}
```

Perbedaan dari `Candi`: ada `time`, `category`, dan `imageCredit`. `built` dan `type` dari proyek acuan diganti secara sadar, sehingga kelompok tidak sekadar mengganti nama variabel.

### 7.2 Daftar awal festival (usulan 12, pilih ≥10)

| Festival | Daerah | Kategori | Catatan |
| --- | --- | --- | --- |
| Pasola | Sumba, NTT | Adat / olahraga tradisional | Perang berkuda, terkait musim tanam |
| Tabuik | Pariaman, Sumatera Barat | Keagamaan / adat | Terkait peringatan Asyura |
| Reog / Grebeg Suro | Ponorogo, Jawa Timur | Seni | Seni Reog |
| Sekaten | Yogyakarta / Surakarta | Keagamaan / adat | Terkait Maulid Nabi |
| Pesta Kesenian Bali | Denpasar, Bali | Seni | Pergelaran tahunan |
| Festival Lembah Baliem | Wamena, Papua | Adat | Pertunjukan adat suku di lembah |
| Erau | Kutai Kartanegara, Kalimantan Timur | Adat | Pesta adat kesultanan |
| Cap Go Meh | Singkawang, Kalimantan Barat | Adat / keagamaan | Tatung |
| Bau Nyale | Lombok, NTB | Adat | Tangkap cacing laut |
| Karapan Sapi | Madura, Jawa Timur | Olahraga tradisional | Balap sapi |
| Dugderan | Semarang, Jawa Tengah | Keagamaan / adat | Menyambut Ramadan |
| Festival Bidar / Lomba Perahu Bidar | Palembang, Sumatera Selatan | Olahraga tradisional | Lokal, mudah dijelaskan saat presentasi |

**Peringatan akurasi.** Saya sengaja tidak menulis tanggal pasti. Waktu pelaksanaan banyak yang mengikuti kalender adat, Hijriah, atau Imlek dan berubah tiap tahun. Setiap anggota yang mengisi data wajib mencantumkan **sumber** (situs resmi pemda, Kemenparekraf, atau media yang bisa diverifikasi) dan menulis waktu sebagai periode umum, bukan tanggal. Jangan mengarang deskripsi; jika tidak yakin, tulis lebih singkat.

### 7.3 Penyimpanan lokal (SharedPreferences)

| Key | Isi | Dienkripsi |
| --- | --- | --- |
| `fullname` | Nama lengkap | Ya (AES, base64) |
| `username` | Username | Ya |
| `password` | Password | Ya |
| `key`, `iv` | Kunci dan IV AES | Tidak (lihat 8.4) |
| `isSignedIn` | bool | Tidak |
| `favorite_<nama festival>` | bool | Tidak |

> **Keputusan desain yang perlu disadari:** kunci favorit memakai nama festival. Nama harus unik dan tidak diubah setelah dipakai. Alternatif yang lebih rapi: tambahkan field `id` pada model. Rekomendasi saya: pakai `id` (slug, mis. `pasola`), karena nama bisa direvisi saat data dibenahi.

## 8. Persyaratan teknis

### 8.1 Stack

- Flutter (SDK sesuai versi di perangkat tim), Dart, Material 3.
- Dependensi:

| Paket | Fungsi |
| --- | --- |
| `cached_network_image` | Galeri dari URL + cache |
| `shared_preferences` | Penyimpanan lokal |
| `encrypt` | AES |

Jangan menambah paket di luar daftar kecuali ada alasan yang bisa dijelaskan saat presentasi. Setiap paket baru = satu hal lagi yang harus dipertanggungjawabkan.

### 8.2 Struktur folder

```text
festival_nusantara/
├── images/                     ← aset lokal (didaftarkan di pubspec.yaml)
├── lib/
│   ├── main.dart               ← tema, routes, MainScreen
│   ├── models/festival.dart
│   ├── data/festival_data.dart ← festivalList
│   ├── widgets/
│   │   ├── festival_card.dart
│   │   └── profile_info_item.dart
│   └── screens/
│       ├── home_screen.dart
│       ├── search_screen.dart
│       ├── favorite_screen.dart
│       ├── detail_screen.dart
│       ├── profile_screen.dart
│       ├── sign_in_screen.dart
│       └── sign_up_screen.dart
└── pubspec.yaml
```

Nama proyek: `festival_nusantara` (huruf kecil dan garis bawah, sesuai aturan Materi 1).

### 8.3 Konfigurasi Android

- `AndroidManifest.xml`: izin `INTERNET`, label aplikasi "Festival Nusantara".
- `pubspec.yaml`: daftarkan `images/` (indentasi YAML 2 spasi, satu salah spasi membuat `pub get` gagal).

### 8.4 Catatan keamanan (jangan dilewati saat presentasi)

Skema di materi menyimpan `key` dan `iv` **di SharedPreferences yang sama** dengan data terenkripsi. Artinya siapa pun yang bisa membaca penyimpanan aplikasi bisa mendekripsi semuanya. Ini cukup untuk tujuan belajar (menunjukkan cara kerja AES), tetapi **bukan keamanan sungguhan**. Selain itu `Key.fromLength(32)` menghasilkan kunci yang dapat ditebak, bukan acak.

Sikap yang saya sarankan: implementasikan sesuai materi karena itulah yang dinilai, tapi kelompok **menyebutkan keterbatasan ini sendiri** di laporan/presentasi dan menyebut alternatif (`flutter_secure_storage`, hash dengan salt untuk password). Dosen yang bertanya "apakah ini aman?" akan lebih terkesan dengan jawaban jujur ini daripada jawaban "aman karena dienkripsi".

Keterbatasan lain yang sebaiknya diketahui: aplikasi hanya mendukung **satu akun** per perangkat (Sign Up kedua menimpa yang pertama), dan favorit tidak dipisah per akun kecuali kunci menyertakan username. Putuskan sebagai kelompok: terima keterbatasan itu dan tulis di dokumen, atau tambahkan username ke kunci favorit (`fav_<username>_<id>`).

## 9. Desain antarmuka

- **Palet:** hindari ungu `deepPurple` bawaan proyek acuan agar tampilan tidak identik. Usulan: terakota/merah bata sebagai warna utama (`seedColor`), krem untuk permukaan, aksen emas. Tentukan satu warna dan terapkan lewat `ThemeData` di `main.dart`, bukan di tiap widget.
- **Tipografi:** font bawaan Material cukup. Menambah font = menambah aset yang harus didaftarkan.
- **Kartu:** sudut membulat, foto dibungkus `Expanded` + `ClipRRect`, nama tebal, kategori kecil.
- **Konsistensi:** semua jarak kelipatan 4/8. `const` dipakai pada widget statis (Materi 4 dan 7).
- **Aksesibilitas minimum:** kontras teks memadai, area ketuk ikon tidak terlalu kecil.
- **Keadaan kosong dan error wajib dirancang**, bukan diserahkan ke default: hasil cari kosong, belum ada favorit, belum login, gambar gagal dimuat.

## 10. Aset gambar dan lisensi

Kebutuhan: 1 foto utama per festival (lokal) + 2–3 foto galeri.

| Sumber | Catatan lisensi |
| --- | --- |
| **Wikimedia Commons** | Sumber paling aman untuk festival budaya. Lisensi bervariasi (CC BY, CC BY-SA, domain publik). **Wajib** mencantumkan pembuat dan lisensi di `imageCredit`. |
| **Unsplash / Pexels / Pixabay** | Bebas pakai, atribusi tidak wajib tetapi sopan. Cakupan festival Indonesia terbatas. |
| Situs pemerintah/pariwisata, media, Google Images | **Jangan** diambil begitu saja; umumnya berhak cipta. Pakai hanya jika ada izin. |

Aturan tim:
1. Simpan di spreadsheet bersama: nama festival, URL sumber, pembuat, lisensi, nama file.
2. Kompres ke lebar ≤ 1200 px, format JPG, target < 300 KB per foto. Folder `images/` yang membengkak memperlambat build.
3. Nama file huruf kecil tanpa spasi: `pasola.jpg`.
4. Halaman Tentang/kredit di aplikasi (opsional, nilai tambah): daftar atribusi.

Kalau sudah siap mencari aset, minta saja ke saya per festival; saya bisa membantu menelusuri sumber dan memeriksa lisensinya satu per satu.

## 11. Pembagian kerja dan jadwal

**Tenggat: [ASUMSI] belum diketahui. Isi: ________.** Jadwal di bawah dalam urutan, bukan tanggal.

### 11.1 Usulan pembagian (silakan tukar)

Prinsip: setiap orang memiliki satu fitur dari awal sampai akhir, supaya bisa menjelaskannya sendiri.

| Anggota | Tanggung jawab utama | Wajib bisa dijelaskan |
| --- | --- | --- |
| Dzikri | Setup proyek, `main.dart`, tema, navigasi 4 tab, routes | Bagaimana `MainScreen` dan `routes` bekerja |
| Aldi | Model, data festival, `HomeScreen`, `FestivalCard` | `GridView.builder`, model `final`/`required` |
| Adit | `DetailScreen` (header, info, galeri), Hero | `Stack`, `ListView` horizontal, `CachedNetworkImage` |
| Dzaky | `SearchScreen` + filter kategori, `FavoriteScreen` | Filter dengan `where`, `Expanded` di `Column`, refresh dengan `.then` |
| Abi | `SignUp`, `SignIn`, `Profile`, enkripsi AES | Validasi RegExp, AES, `SharedPreferences`, `async/await` |

Beban Abi paling berat (tiga layar + enkripsi). Jika ingin lebih rata, pindahkan `ProfileScreen` ke Dzikri.

### 11.2 Fase

| Fase | Isi | Selesai jika |
| --- | --- | --- |
| 0 | Sepakati scope, repo Git, kumpulkan aset + data | PRD disetujui, ≥10 festival dengan sumber |
| 1 | Proyek + model + data + Home | Grid tampil dari data nyata |
| 2 | Detail + navigasi + Search | Alur Home → Detail → kembali berjalan |
| 3 | Sign Up/In + Profil + Favorit | Semua kriteria F5–F8 terpenuhi |
| 4 | Hero, filter kategori, polishing | F9–F10 selesai |
| 5 | Pengujian silang + persiapan presentasi | Checklist bagian 13 lulus |

**Aturan kerja bersama:** pakai Git (satu branch per fitur, merge lewat pull request kecil). Konflik paling sering terjadi di `main.dart` dan `pubspec.yaml`, jadi hanya satu orang yang mengubah dua file itu; yang lain meminta lewat chat.

## 12. Orisinalitas dan pertanggungjawaban

Karena kelompok harus menjelaskan awal pembuatan kode:

- Proyek acuan adalah materi belajar. Struktur boleh meniru, **isi harus berbeda** secara bermakna: model berbeda, kategori, filter, tema, data, teks UI.
- Jangan menyalin blok kode yang tidak dipahami. Jika memakai bantuan AI atau referensi, pastikan pemilik fitur bisa menulis ulang bagian inti tanpa melihat.
- **Latihan sebelum presentasi:** tiap anggota menjalankan demo fiturnya dan menjawab "kenapa pakai X, bukan Y?" (mis. kenapa `Expanded` membungkus `ListView`, kenapa `async` pada `SharedPreferences`, kenapa `dispose()` controller).
- Siapkan jawaban untuk: "Apa beda `StatelessWidget` dan `StatefulWidget` di layar Anda?", "Kenapa tidak pakai Provider?", "Apakah enkripsi ini aman?".

## 13. Rencana pengujian

Dijalankan oleh orang yang **bukan** pembuat fiturnya.

| # | Skenario | Hasil yang diharapkan |
| --- | --- | --- |
| 1 | Buka Home, gulir semua kartu | Tidak ada overflow, semua gambar tampil |
| 2 | Ketuk kartu → tekan tombol kembali | Kembali ke tab yang sama |
| 3 | Cari "bali", lalu hapus dengan X | Hasil tersaring, lalu semua tampil kembali |
| 4 | Cari kata ngawur | Pesan "tidak ditemukan" |
| 5 | Sign Up dengan password lemah | Pesan error tampil, tidak lanjut |
| 6 | Sign Up valid → Sign In | Berhasil, Profil menampilkan nama dan username |
| 7 | Tekan hati sebelum login | Diarahkan ke Sign In |
| 8 | Favoritkan 2 festival, tutup paksa aplikasi, buka lagi | Tetap favorit; Profil menunjukkan 2 |
| 9 | Batalkan favorit dari Detail → kembali ke tab Favorite | Daftar sudah terbarui |
| 10 | Matikan internet, buka Detail | Galeri tampil ikon error, aplikasi tidak crash |
| 11 | Ubah nama di Profil, restart aplikasi | Nama baru bertahan |
| 12 | Sign Out | Data profil kosong, Favorite meminta login |
| 13 | Uji di layar kecil dan keyboard terbuka | Form tidak overflow |
| 14 | `flutter analyze` | Tanpa error; peringatan `const` dirapikan |

Uji minimal di satu emulator dan satu HP asli.

## 14. Risiko, asumsi, dan pertanyaan terbuka

### Risiko

| Risiko | Dampak | Mitigasi |
| --- | --- | --- |
| Hanya 1–2 orang yang benar-benar mengerti kode | Gagal saat tanya jawab | Pemilik fitur per orang, latihan saling menguji (bagian 12) |
| Konflik Git di `main.dart` / `pubspec.yaml` | Waktu hilang | Satu penjaga file tersebut |
| Foto berhak cipta | Masalah etika/akademik | Hanya sumber di bagian 10, spreadsheet kredit |
| Data festival salah | Kredibilitas turun | Sumber wajib, hindari tanggal pasti |
| Cakupan melebar (Could dikerjakan sebelum Must) | Proyek tak selesai | Kunci urutan MoSCoW |
| Pergantian versi Flutter/paket antar anggota | "Di laptopku jalan" | Samakan versi Flutter, commit `pubspec.lock` |
| Tampilan terlalu mirip proyek acuan | Dianggap salinan | Bagian 5 (F10), 7 (model), 9 (tema) |

### Asumsi

- [ASUMSI] Tenggat dan format pengumpulan (repo, APK, laporan, demo) belum diketahui.
- [ASUMSI] Dosen mengizinkan topik dan struktur yang mengikuti materi praktikum.
- [ASUMSI] Penyimpanan dengan SharedPreferences diterima; Provider tidak diwajibkan (di repo acuan Provider hanya teori).
- [ASUMSI] Tidak ada batasan jumlah festival minimum selain yang saya tetapkan (10).

### Pertanyaan terbuka (tanyakan ke dosen / putuskan bersama)

1. Apa rubrik penilaian dan apakah ada fitur yang wajib ada?
2. Apakah dikumpulkan sebagai APK, repo, atau keduanya? Perlu laporan tertulis?
3. Apakah State Management (Provider) diwajibkan untuk tugas ini?
4. Satu akun per perangkat diterima, atau butuh multi-akun?
5. Kunci favorit: pakai `id` slug (disarankan) atau nama festival?

## 15. Pemetaan materi → fitur

| Materi | Dipakai di |
| --- | --- |
| 1 Struktur proyek | Setup, `pubspec.yaml`, izin INTERNET |
| 2 Widget dasar | Semua layar |
| 3 Detail screen | `DetailScreen` |
| 4 Profile screen | `ProfileScreen`, `ProfileInfoItem` |
| 5 Sign In screen | Form login/daftar, `ThemeData` |
| 6 State management | Tidak dipakai (opsi F13) |
| 7 ListView | `SearchScreen` |
| 8 GridView | `HomeScreen`, `FavoriteScreen` |
| 9 Navigasi | `MainScreen`, routes |
| 10 Interaksi | Tap kartu, Hero, `InkWell` |
| 11 Masukan pengguna | Validasi RegExp, `dispose()` |
| 12 Penyimpanan lokal | Favorit, status login |
| 13 Otentikasi | AES pada akun |

## 16. Definisi selesai (Definition of Done)

- Semua fitur **Must** memenuhi kriteria penerimaan di bagian 5.1.
- Pengujian bagian 13 lulus tanpa error merah di Debug Console.
- ≥10 festival dengan sumber data dan kredit foto tercatat.
- `flutter analyze` bersih.
- Seluruh lima anggota sudah latihan menjelaskan bagian masing-masing.
- Dokumen keterbatasan keamanan (8.4) tercantum di laporan atau slide.
