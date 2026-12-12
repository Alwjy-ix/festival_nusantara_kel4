# Praktikum Flutter "Wisata Candi" — Modul 1–10

Sumber: repo `modul-belajar-wisata-candi`, file `src/data/modulesData.js`. Diubah ke Markdown tanpa mengubah isi materi.

Label aksi pada file: **BARU** = file dibuat baru, **UBAH** = file yang sudah ada diedit, **KONFIG** = file konfigurasi.


---

# Modul 1: Setup Proyek & Struktur wisata_candi

- Tahap: Tahap 1 • Persiapan Proyek
- File utama: `pubspec.yaml`
- Ringkasan: Buat proyek Flutter, atur pubspec.yaml, folder images/, dan izin internet Android.

Buat kerangka awal proyek **wisata_candi**, siapkan folder penyimpanan gambar serta source code, dan daftarkan izin internet Android agar gambar galeri dari URL nanti bisa dimuat.

## File yang disentuh

| Aksi | Path | Catatan |
| --- | --- | --- |
| KONFIG | `pubspec.yaml` | Daftarkan folder images/ dan package cached_network_image |
| KONFIG | `android/app/src/main/AndroidManifest.xml` | Tambahkan permission INTERNET dan label aplikasi |
| BARU | `lib/{data,models,screens,widgets}/` | Siapkan 4 folder agar kode tiap layar rapi |
| BARU | `images/` | Folder foto lokal candi (di root proyek, sejajar lib/) |

## Perintah Membuat Proyek & Pasang Package

```bash
flutter create wisata_candi
cd wisata_candi
flutter pub add cached_network_image
flutter run
```

## Langkah Pengerjaan

### 1. Buat Proyek & Susun Folder

Aksi: **KONFIG** • File: `wisata_candi/` • Lokasi: Root proyek & di dalam folder lib/

Nama proyek Flutter wajib `lowercase_with_underscores` (boleh `wisata_candi`, tidak boleh `WisataCandi` atau `wisata-candi`). Setelah `flutter create wisata_candi`, buat struktur folder berikut:

1. Unduh sumber daya gambar & data awal proyek di `bit.ly/p11-pab1-ganjil2324`.
2. Buat folder `images/` di root proyek (sejajar dengan `lib/`), lalu salin semua foto candi (misal `borobudur.jpeg`) ke dalamnya.
3. Di dalam `lib/`, buat 4 folder: `data/`, `models/`, `screens/`, dan `widgets/`.

### 2. Daftarkan Asset & Package di pubspec.yaml

Aksi: **KONFIG** • File: `pubspec.yaml` • Lokasi: Bagian dependencies dan flutter.assets (perhatikan indentasi 2 spasi)

Daftarkan folder `images/` agar Flutter mengenali seluruh gambar lokal di dalamnya, lalu jalankan `flutter pub get`.

> **Indentasi YAML sensitif** (warning): Salah 1 spasi di `pubspec.yaml` akan membuat `flutter pub get` gagal. Pastikan `- images/` sejajar dengan dua spasi di bawah `assets:`.

**pubspec.yaml**

```yaml
name: wisata_candi
description: Aplikasi wisata candi.
version: 1.0.0+1

dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  cached_network_image: ^3.4.1

flutter:
  uses-material-design: true
  assets:
    - images/
```

_Baris yang disorot (nomor baris di blok kode di atas): 9, 13, 14. Baris hijau: package cached_network_image dan pendaftaran folder images/_

### 3. Tambah Permission INTERNET & Label Aplikasi

Aksi: **KONFIG** • File: `android/app/src/main/AndroidManifest.xml` • Lokasi: Tag <uses-permission> ditulis sebelum <application>

Saat mode debug, Flutter otomatis memberi izin internet, tetapi untuk build rilis kita wajib menuliskannya di `AndroidManifest.xml`.

**AndroidManifest.xml**

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
  <uses-permission android:name="android.permission.INTERNET"/>

  <application
      android:label="Wisata Candi"
      android:icon="@mipmap/ic_launcher">
    <activity android:name=".MainActivity" />
  </application>
</manifest>
```

_Baris yang disorot (nomor baris di blok kode di atas): 2, 5. Baris hijau: izin INTERNET dan label "Wisata Candi"_

## Kode lengkap file hasil modul

Konfigurasi proyek setelah Modul 1 selesai:

### `pubspec.yaml` (KONFIG)

Dependensi dasar + pendaftaran folder images/

```yaml
name: wisata_candi
description: Aplikasi wisata candi.
version: 1.0.0+1

environment:
  sdk: ^3.5.0

dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  cached_network_image: ^3.4.1

flutter:
  uses-material-design: true
  assets:
    - images/
```

### `android/app/src/main/AndroidManifest.xml` (KONFIG)

Permission INTERNET dan label aplikasi

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
  <uses-permission android:name="android.permission.INTERNET"/>

  <application
      android:label="Wisata Candi"
      android:icon="@mipmap/ic_launcher">
    <activity android:name=".MainActivity" />
  </application>
</manifest>
```

## Hasil akhir modul

Proyek `wisata_candi` berhasil dibuat, folder asset dan kode sudah tertata, dan aplikasi bawaan Flutter dapat dijalankan tanpa error.

Checklist:

- [ ] Proyek berjalan di emulator (`flutter run` atau `F5`) tanpa error `pubspec.yaml`.
- [ ] Folder `images/` dan `lib/{data,models,screens,widgets}` sudah terbentuk.
- [ ] Izin `INTERNET` sudah tertulis di `AndroidManifest.xml`.

Gambaran hasil:

```text
wisata_candi/
├── images/        (foto candi)
├── lib/
│   ├── data/
│   ├── models/
│   ├── screens/
│   ├── widgets/
│   └── main.dart
└── pubspec.yaml   (images/ + cached_network_image)
```


---

# Modul 2: Model Data & DetailScreen

- Tahap: Tahap 2 • Data & Layar Detail
- File utama: `lib/screens/detail_screen.dart`
- Ringkasan: Buat model Candi, data candiList, dan layar DetailScreen (Header, Info, Galeri).

Siapkan cetakan data `Candi` beserta daftar candi di `candi_data.dart`, lalu bangun layar pertama yang tampil di aplikasi: `DetailScreen`.

## File yang disentuh

| Aksi | Path | Catatan |
| --- | --- | --- |
| BARU | `lib/models/candi.dart` | Class model Candi |
| BARU | `lib/data/candi_data.dart` | List data dummy candiList |
| BARU | `lib/screens/detail_screen.dart` | Tampilan Header, Info, dan Galeri candi |
| UBAH | `lib/main.dart` | Arahkan home ke DetailScreen(candi: candiList[0]) |

## Langkah Pengerjaan

### 1. Buat Model Candi & Data candiList

Aksi: **BARU** • File: `lib/models/candi.dart` • Lokasi: Buat file baru lalu salin data candi_data.dart dari resource

Properti `isFavorite` sengaja tidak diberi `final` karena nilainya dapat berubah. Setelah `candi.dart`, masukkan `candi_data.dart` ke `lib/data/`.

**lib/models/candi.dart**

```dart
class Candi {
  final String name;
  final String location;
  final String description;
  final String built;
  final String type;
  final String imageAsset;
  final List<String> imageUrls;
  bool isFavorite;

  Candi({
    required this.name,
    required this.location,
    required this.description,
    required this.built,
    required this.type,
    required this.imageAsset,
    required this.imageUrls,
    this.isFavorite = false,
  });
}
```

### 2. Susun DetailHeader (Gambar Utama + Tombol Back)

Aksi: **BARU** • File: `lib/screens/detail_screen.dart` • Lokasi: Bagian paling atas di dalam Column Scaffold.body

Gunakan `Stack` agar tombol panah kembali menumpuk di atas foto utama. Gunakan `.withValues(alpha: 0.8)` karena `.withOpacity()` sudah deprecated di Flutter baru.

**DetailHeader di detail_screen.dart**

```dart
Stack(
  children: [
    // image utama
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(
          candi.imageAsset,
          width: double.infinity,
          height: 300,
          fit: BoxFit.cover,
        ),
      ),
    ),
    // tombol back kustom
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.deepPurple[100]?.withValues(alpha: 0.8),
          shape: BoxShape.circle,
        ),
        child: IconButton(
          onPressed: () {
            // Diisi Navigator.pop di Modul 7
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),
    ),
  ],
),
```

_Baris yang disorot (nomor baris di blok kode di atas): 1, 15, 22, 26. Baris hijau: Stack menumpuk tombol back lingkaran di atas ClipRRect_

### 3. Susun DetailInfo, DetailGallery & Bungkus SingleChildScrollView

Aksi: **BARU** • File: `lib/screens/detail_screen.dart` • Lokasi: Di bawah Stack pada Column, lalu bungkus Column utama dengan SingleChildScrollView

Di bawah `DetailHeader`, pasang judul + tombol favorit, 3 baris info (Lokasi, Dibangun, Tipe), deskripsi, dan galeri horizontal. Wajib bungkus `ListView.builder` horizontal dengan `SizedBox(height: 100)`, dan bungkus `Column` luar dengan `SingleChildScrollView` agar tidak overflow.

**Pola DetailGallery & Scroll Wrapper**

```dart
// Di Scaffold body:
body: SingleChildScrollView(
  child: Column(
    children: [
      // 1. DetailHeader (Stack di atas)
      // 2. DetailInfo (Row nama & favorit, Row info, Divider, Deskripsi)
      // 3. DetailGallery:
      Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Divider(color: Colors.deepPurple.shade100),
            const Text('Galeri', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: candi.imageUrls.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: CachedNetworkImage(
                        imageUrl: candi.imageUrls[index],
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                        placeholder: (context, url) =>
                            Container(width: 120, height: 120, color: Colors.deepPurple[50]),
                        errorWidget: (context, url, error) => const Icon(Icons.error),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ],
  ),
),
```

_Baris yang disorot (nomor baris di blok kode di atas): 2, 16, 17. Baris hijau: SingleChildScrollView mencegah RenderFlex overflow; SizedBox(height: 100) wajib untuk ListView horizontal_

### 4. Pasang DetailScreen sebagai Home Sementara di main.dart

Aksi: **UBAH** • File: `lib/main.dart` • Lokasi: Properti home di dalam MaterialApp

Arahkan `home` sementara ke `DetailScreen(candi: candiList[0])` untuk melihat tampilan detail Candi Borobudur.

**lib/main.dart**

```dart
    return MaterialApp(
      title: 'Wisata Candi',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: DetailScreen(candi: candiList[0]),
    );
```

_Baris yang disorot (nomor baris di blok kode di atas): 9_

## Kode lengkap file hasil modul

### `lib/models/candi.dart` (BARU)

Model data Candi

```dart
class Candi {
  final String name;
  final String location;
  final String description;
  final String built;
  final String type;
  final String imageAsset;
  final List<String> imageUrls;
  bool isFavorite;

  Candi({
    required this.name,
    required this.location,
    required this.description,
    required this.built,
    required this.type,
    required this.imageAsset,
    required this.imageUrls,
    this.isFavorite = false,
  });
}
```

### `lib/screens/detail_screen.dart` (BARU)

Kode utuh DetailScreen versi UI awal (StatelessWidget)

```dart
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:wisata_candi/models/candi.dart';

class DetailScreen extends StatelessWidget {
  final Candi candi;

  const DetailScreen({super.key, required this.candi});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // DetailHeader
            Stack(
              children: [
                // image utama
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      candi.imageAsset,
                      width: double.infinity,
                      height: 300,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // tombol back kustom
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 32,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.deepPurple[100]?.withValues(alpha: 0.8),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.arrow_back),
                    ),
                  ),
                ),
              ],
            ),
            // DetailInfo
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        candi.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.favorite_border),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.place, color: Colors.red),
                      const SizedBox(width: 8),
                      const SizedBox(
                        width: 70,
                        child: Text(
                          'Lokasi',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(': ${candi.location}'),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.calendar_month, color: Colors.blue),
                      const SizedBox(width: 8),
                      const SizedBox(
                        width: 70,
                        child: Text(
                          'Dibangun',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(': ${candi.built}'),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.house, color: Colors.green),
                      const SizedBox(width: 8),
                      const SizedBox(
                        width: 70,
                        child: Text(
                          'Tipe',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(': ${candi.type}'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Divider(color: Colors.deepPurple.shade100),
                  const SizedBox(height: 16),
                  const Text(
                    'Deskripsi',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(candi.description),
                ],
              ),
            ),
            // DetailGallery
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Divider(color: Colors.deepPurple.shade100),
                  const Text(
                    'Galeri',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: candi.imageUrls.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.deepPurple.shade100,
                                width: 2,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: CachedNetworkImage(
                                imageUrl: candi.imageUrls[index],
                                width: 120,
                                height: 120,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  width: 120,
                                  height: 120,
                                  color: Colors.deepPurple[50],
                                ),
                                errorWidget: (context, url, error) =>
                                    const Icon(Icons.error),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Tap untuk memperbesar',
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

## Hasil akhir modul

Halaman `DetailScreen` untuk `candiList[0]` (Candi Borobudur) tampil utuh dan bisa di-scroll ke bawah.

Checklist:

- [ ] Gambar utama candi sudut membulat tampil dengan tombol panah lingkaran di kiri atas.
- [ ] Nama candi, ikon hati, Lokasi, Dibangun, Tipe, dan Deskripsi tampil tanpa garis error overflow kuning-hitam.
- [ ] Bagian Galeri bisa digeser secara horizontal.
- [ ] Catatan: Tombol back dan tombol favorit memang belum bereaksi (akan diaktifkan di Modul 7 dan Modul 9).

Gambaran hasil:

```text
┌────────────────────────┐
│ (←)  [Gambar Utama]    │
├────────────────────────┤
│ Candi Borobudur      ♡ │
│ 📍 Lokasi  : Magelang   │
│ 📅 Dibangun: Abad ke-9 │
│ 🏛 Tipe    : Buddha    │
├────────────────────────┤
│ Deskripsi ...          │
├────────────────────────┤
│ Galeri [][][][] ──►    │
└────────────────────────┘
```


---

# Modul 3: HomeScreen & ItemCard (GridView)

- Tahap: Tahap 3 • Katalog Utama
- File utama: `lib/screens/home_screen.dart`
- Ringkasan: Tampilkan semua candi dalam grid 2 kolom menggunakan GridView.builder dan custom widget ItemCard.

Buat komponen kartu `ItemCard` untuk menampilkan satu candi, lalu susun seluruh data `candiList` ke dalam grid 2 kolom di `HomeScreen`.

## File yang disentuh

| Aksi | Path | Catatan |
| --- | --- | --- |
| BARU | `lib/widgets/item_card.dart` | Kartu candi (foto, nama, tipe) untuk GridView |
| BARU | `lib/screens/home_screen.dart` | Layar grid 2 kolom berisi daftar candi |
| UBAH | `lib/main.dart` | Ganti sementara home ke HomeScreen() |

## Langkah Pengerjaan

### 1. Buat Custom Widget ItemCard

Aksi: **BARU** • File: `lib/widgets/item_card.dart` • Lokasi: Buat file baru di lib/widgets/

Setiap sel grid memakai `Card` berisi `Column`: gambar dibungkus `Expanded` + `ClipRRect` agar tinggi kartu seragam, diikuti nama dan tipe candi.

**lib/widgets/item_card.dart**

```dart
import 'package:flutter/material.dart';
import 'package:wisata_candi/models/candi.dart';

class ItemCard extends StatelessWidget {
  final Candi candi;

  const ItemCard({super.key, required this.candi});

  @override
  Widget build(BuildContext context) {
    // TODO Modul 7: bungkus Card dengan InkWell untuk buka DetailScreen
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.all(4),
      elevation: 1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            // TODO Modul 10: bungkus ClipRRect dengan Hero
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                candi.imageAsset,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 8),
            child: Text(
              candi.name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, bottom: 8),
            child: Text(candi.type, style: const TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }
}
```

_Baris yang disorot (nomor baris di blok kode di atas): 4, 9, 10, 11, 17, 18. Baris hijau: parameter candi (4), shape Card (9-13), dan Expanded gambar (17-24)_

### 2. Buat HomeScreen dengan GridView.builder

Aksi: **BARU** • File: `lib/screens/home_screen.dart` • Lokasi: Buat file baru di lib/screens/, lalu set home: HomeScreen() di lib/main.dart

`GridView.builder` jauh lebih hemat memori dibanding `GridView.count` karena hanya merender item yang terlihat di layar. Atur `crossAxisCount: 2` pada `SliverGridDelegateWithFixedCrossAxisCount`.

**lib/screens/home_screen.dart**

```dart
import 'package:flutter/material.dart';
import 'package:wisata_candi/data/candi_data.dart';
import 'package:wisata_candi/models/candi.dart';
import 'package:wisata_candi/widgets/item_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wisata Candi')),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        padding: const EdgeInsets.all(8),
        itemCount: candiList.length,
        itemBuilder: (context, index) {
          Candi candi = candiList[index];
          return ItemCard(candi: candi);
        },
      ),
    );
  }
}
```

_Baris yang disorot (nomor baris di blok kode di atas): 18, 19, 20, 23, 24. Baris hijau: gridDelegate 2 kolom dan return ItemCard(candi: candi)_

## Kode lengkap file hasil modul

### `lib/widgets/item_card.dart` (BARU)

Custom widget ItemCard (versi awal sebelum InkWell & Hero)

```dart
import 'package:flutter/material.dart';
import 'package:wisata_candi/models/candi.dart';

class ItemCard extends StatelessWidget {
  final Candi candi;

  const ItemCard({super.key, required this.candi});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.all(4),
      elevation: 1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                candi.imageAsset,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 8),
            child: Text(
              candi.name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, bottom: 8),
            child: Text(candi.type, style: const TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }
}
```

### `lib/screens/home_screen.dart` (BARU)

GridView.builder 2 kolom

```dart
import 'package:flutter/material.dart';
import 'package:wisata_candi/data/candi_data.dart';
import 'package:wisata_candi/models/candi.dart';
import 'package:wisata_candi/widgets/item_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wisata Candi')),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        padding: const EdgeInsets.all(8),
        itemCount: candiList.length,
        itemBuilder: (context, index) {
          Candi candi = candiList[index];
          return ItemCard(candi: candi);
        },
      ),
    );
  }
}
```

## Hasil akhir modul

Saat `home: const HomeScreen()` dijalankan di `main.dart`, layar menampilkan seluruh katalog candi dalam grid 2 kolom.

Checklist:

- [ ] Judul AppBar bertuliskan `Wisata Candi`.
- [ ] Semua candi di `candiList` tampil rapi dalam 2 kolom dengan sudut gambar membulat (`radius: 15`), nama bold, dan tipe candi di bawahnya.
- [ ] Daftar dapat digulir vertikal tanpa overflow.

Gambaran hasil:

```text
┌────────────────────────┐
│ Wisata Candi           │
├───────────┬────────────┤
│ [Gambar]  │ [Gambar]   │
│ Borobudur │ Mendut     │
│ Buddha    │ Buddha     │
├───────────┼────────────┤
│ [Gambar]  │ [Gambar]   │
│ Prambanan │ Lumbung    │
│ Hindu     │ Buddha     │
└───────────┴────────────┘
```


---

# Modul 4: SearchScreen & Pencarian Real-Time (ListView)

- Tahap: Tahap 4 • Fitur Pencarian
- File utama: `lib/screens/search_screen.dart`
- Ringkasan: Susun daftar candi dengan ListView.builder sekaligus lengkapi filter pencarian, tombol clear, dan tap ke DetailScreen.

Buat `SearchScreen` dengan `TextField` di atas dan `ListView.builder` di dalam `Expanded`. Di modul ini kita langsung melengkapi fungsi filter pencarian real-time, tombol hapus input (`Icons.clear`), dan tap kartu untuk membuka `DetailScreen`.

## File yang disentuh

| Aksi | Path | Catatan |
| --- | --- | --- |
| BARU | `lib/screens/search_screen.dart` | Kolom pencarian, fungsi filter _filterCandis, tombol clear, dan daftar Card candi |
| UBAH | `lib/main.dart` | Ubah sementara home menjadi SearchScreen() untuk pengujian |

## Langkah Pengerjaan

### 1. Siapkan State, Fungsi Filter & dispose()

Aksi: **BARU** • File: `lib/screens/search_screen.dart` • Lokasi: Di dalam _SearchScreenState, di atas metode build()

Inisialisasi `_filteredCandis` dengan `candiList` agar semua candi tampil di awal. Fungsi `_filterCandis()` memfilter berdasarkan `name` atau `location` tanpa membedakan huruf besar/kecil.

**State & Fungsi Filter di _SearchScreenState**

```dart
List<Candi> _filteredCandis = candiList;
final TextEditingController _searchController = TextEditingController();

void _filterCandis() {
  final query = _searchController.text.toLowerCase();
  setState(() {
    _filteredCandis = candiList.where((candi) {
      return candi.name.toLowerCase().contains(query) ||
          candi.location.toLowerCase().contains(query);
    }).toList();
  });
}

@override
void dispose() {
  _searchController.dispose();
  super.dispose();
}
```

_Baris yang disorot (nomor baris di blok kode di atas): 5, 6, 7, 8, 9, 10, 11, 12. Baris hijau: fungsi _filterCandis memanggil setState untuk memperbarui daftar hasil_

### 2. Pasang TextField Pencarian + Tombol Clear (X)

Aksi: **BARU** • File: `lib/screens/search_screen.dart` • Lokasi: Anak pertama di dalam Column Scaffold.body

Pasang `onChanged: (_) => _filterCandis()` pada `TextField`. Gunakan `suffixIcon` bersyarat agar ikon `Icons.clear` hanya muncul ketika teks pencarian tidak kosong.

**TextField Pencarian di search_screen.dart**

```dart
Padding(
  padding: const EdgeInsets.all(16),
  child: Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(5),
      color: Colors.deepPurple[50],
    ),
    child: TextField(
      controller: _searchController,
      onChanged: (_) => _filterCandis(),
      autofocus: false,
      decoration: InputDecoration(
        hintText: 'Cari candi ...',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: _searchController.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  _filterCandis();
                },
              )
            : null,
        border: InputBorder.none,
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.deepPurple),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
    ),
  ),
),
```

_Baris yang disorot (nomor baris di blok kode di atas): 10, 14, 15, 16, 17, 18, 19, 20. Baris hijau: onChanged memicu filter real-time, suffixIcon menghapus teks dan mereset daftar_

### 3. Pasang Expanded + ListView.builder & Tap ke DetailScreen

Aksi: **BARU** • File: `lib/screens/search_screen.dart` • Lokasi: Anak kedua di dalam Column (tepat di bawah Padding TextField)

Bungkus `ListView.builder` dengan `Expanded` agar tidak terjadi error ukuran tak terbatas di dalam `Column`. Bungkus `Card` dengan `GestureDetector` untuk membuka `DetailScreen(candi: candi)`.

**Expanded + ListView.builder di search_screen.dart**

```dart
Expanded(
  child: ListView.builder(
    itemCount: _filteredCandis.length,
    itemBuilder: (context, index) {
      final candi = _filteredCandis[index];
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(candi: candi),
            ),
          );
        },
        child: Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                width: 100,
                height: 100,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(candi.imageAsset, fit: BoxFit.cover),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        candi.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(candi.location),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  ),
),
```

_Baris yang disorot (nomor baris di blok kode di atas): 1, 6, 7, 8, 9. Baris hijau: Expanded membungkus ListView.builder, GestureDetector membuka DetailScreen_

## Kode lengkap file hasil modul

### `lib/screens/search_screen.dart` (BARU)

Kode lengkap SearchScreen dengan filter real-time, tombol clear, dan tap ke DetailScreen

```dart
import 'package:flutter/material.dart';
import 'package:wisata_candi/data/candi_data.dart';
import 'package:wisata_candi/models/candi.dart';
import 'package:wisata_candi/screens/detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List<Candi> _filteredCandis = candiList;
  final TextEditingController _searchController = TextEditingController();

  void _filterCandis() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredCandis = candiList.where((candi) {
        return candi.name.toLowerCase().contains(query) ||
            candi.location.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pencarian Candi')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.deepPurple[50],
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => _filterCandis(),
                autofocus: false,
                decoration: InputDecoration(
                  hintText: 'Cari candi ...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            _filterCandis();
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.deepPurple),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredCandis.length,
              itemBuilder: (context, index) {
                final candi = _filteredCandis[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(candi: candi),
                      ),
                    );
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          width: 100,
                          height: 100,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              candi.imageAsset,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  candi.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(candi.location),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
```

## Hasil akhir modul

Saat `home: const SearchScreen()` dijalankan, kolom cari dan daftar candi berfungsi real-time.

Checklist:

- [ ] Mengetik `"Magelang"` atau `"Prambanan"` langsung menyaring daftar di bawahnya.
- [ ] Saat kotak cari berisi teks, ikon `X` (`Icons.clear`) muncul di kanan; menekannya mengosongkan input dan menampilkan seluruh candi lagi.
- [ ] Mengetuk salah satu kartu candi langsung membuka halaman `DetailScreen` candi tersebut.

Gambaran hasil:

```text
┌────────────────────────┐
│ Pencarian Candi        │
│ [🔍 magelang       ✕ ] │
├────────────────────────┤
│ [Img] Candi Borobudur  │
│       Magelang, Jateng │
├────────────────────────┤
│ [Img] Candi Mendut     │
│       Magelang, Jateng │
└────────────────────────┘
```


---

# Modul 5: ProfileScreen & ProfileInfoItem

- Tahap: Tahap 5 • Halaman Profil
- File utama: `lib/screens/profile_screen.dart`
- Ringkasan: Bangun halaman profil dengan Stack melayang, tombol Sign In/Out sementara, dan ekstrak widget ProfileInfoItem.

Buat widget baris info yang dapat digunakan ulang (`ProfileInfoItem`), lalu susun `ProfileScreen` dengan foto profil melayang di atas latar ungu.

## File yang disentuh

| Aksi | Path | Catatan |
| --- | --- | --- |
| BARU | `lib/widgets/profile_info_item.dart` | Custom widget 1 baris info (ikon, label, nilai, tombol edit opsional) |
| BARU | `lib/screens/profile_screen.dart` | Layar profil dengan state isSignedIn dan foto melayang |
| KONFIG | `images/placeholder_image.png` | Pastikan foto profil default ada di folder images/ |

## Langkah Pengerjaan

### 1. Buat Custom Widget ProfileInfoItem (Refactoring)

Aksi: **BARU** • File: `lib/widgets/profile_info_item.dart` • Lokasi: Buat file baru di lib/widgets/

Karena baris Pengguna, Nama, dan Favorit punya susunan yang sama, pisahkan menjadi `ProfileInfoItem`. Lebar label dibuat `MediaQuery.of(context).size.width / 3` agar tanda titik dua / nilainya sejajar vertikal.

**lib/widgets/profile_info_item.dart**

```dart
import 'package:flutter/material.dart';

class ProfileInfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color iconColor;
  final bool showEditIcon;
  final VoidCallback? onEditPressed;

  const ProfileInfoItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.iconColor,
    this.showEditIcon = false,
    this.onEditPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width / 3,
          child: Row(
            children: [
              Icon(icon, color: iconColor),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        Expanded(
          child: Text(': $value', style: const TextStyle(fontSize: 18)),
        ),
        if (showEditIcon)
          IconButton(onPressed: onEditPressed, icon: const Icon(Icons.edit)),
      ],
    );
  }
}
```

_Baris yang disorot (nomor baris di blok kode di atas): 7, 8, 25, 36, 37, 38, 39. Baris hijau: parameter showEditIcon dan onEditPressed untuk fitur edit nama di Modul 8_

### 2. Susun ProfileScreen dengan Stack & State Sementara

Aksi: **BARU** • File: `lib/screens/profile_screen.dart` • Lokasi: Buat file baru di lib/screens/, lalu uji dengan home: ProfileScreen() di main.dart

Gunakan `Stack` dua lapis: lapisan bawah berisi latar `Colors.deepPurple` (tinggi `200`) di atas daftar `ProfileInfoItem`; lapisan atas memakai `Align(alignment: Alignment.topCenter)` dengan `Padding(top: 150)` agar `CircleAvatar` terlihat melayang tepat di garis batas.

**Bagian State & Header di profile_screen.dart**

```dart
bool isSignedIn = false;
String fullName = '';
String userName = '';
int favoriteCandiCount = 0;

void signIn() {
  setState(() {
    isSignedIn = true;
    userName = 'budi';
    fullName = 'Budi Santoso';
    favoriteCandiCount = 3;
  });
}

void signOut() {
  setState(() {
    isSignedIn = false;
    userName = '';
    fullName = '';
    favoriteCandiCount = 0;
  });
}
```

_Baris yang disorot (nomor baris di blok kode di atas): 11, 12, 19, 44. Baris hijau: method signIn() & signOut() sementara pakai setState (nanti dihubungkan ke SharedPreferences di Modul 8)_

## Kode lengkap file hasil modul

### `lib/widgets/profile_info_item.dart` (BARU)

Widget baris informasi profil yang dapat digunakan ulang

```dart
import 'package:flutter/material.dart';

class ProfileInfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color iconColor;
  final bool showEditIcon;
  final VoidCallback? onEditPressed;

  const ProfileInfoItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.iconColor,
    this.showEditIcon = false,
    this.onEditPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width / 3,
          child: Row(
            children: [
              Icon(icon, color: iconColor),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        Expanded(
          child: Text(': $value', style: const TextStyle(fontSize: 18)),
        ),
        if (showEditIcon)
          IconButton(onPressed: onEditPressed, icon: const Icon(Icons.edit)),
      ],
    );
  }
}
```

### `lib/screens/profile_screen.dart` (BARU)

Kode lengkap ProfileScreen (versi UI + state simulasi)

```dart
import 'package:flutter/material.dart';
import 'package:wisata_candi/widgets/profile_info_item.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isSignedIn = false;
  String fullName = '';
  String userName = '';
  int favoriteCandiCount = 0;

  void signIn() {
    setState(() {
      isSignedIn = true;
      userName = 'budi';
      fullName = 'Budi Santoso';
      favoriteCandiCount = 3;
    });
  }

  void signOut() {
    setState(() {
      isSignedIn = false;
      userName = '';
      fullName = '';
      favoriteCandiCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            color: Colors.deepPurple,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                // ProfileHeader
                Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 200 - 50),
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.deepPurple,
                              width: 2,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: const CircleAvatar(
                            radius: 50,
                            backgroundImage: AssetImage(
                              'images/placeholder_image.png',
                            ),
                          ),
                        ),
                        if (isSignedIn)
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.camera_alt,
                              color: Colors.deepPurple[50],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                // ProfileInfo
                const SizedBox(height: 20),
                Divider(color: Colors.deepPurple[100]),
                const SizedBox(height: 4),
                ProfileInfoItem(
                  icon: Icons.lock,
                  label: 'Pengguna',
                  value: userName,
                  iconColor: Colors.amber,
                ),
                const SizedBox(height: 4),
                Divider(color: Colors.deepPurple[100]),
                const SizedBox(height: 4),
                ProfileInfoItem(
                  icon: Icons.person,
                  label: 'Nama',
                  value: fullName,
                  showEditIcon: isSignedIn,
                  onEditPressed: () {},
                  iconColor: Colors.blue,
                ),
                const SizedBox(height: 4),
                Divider(color: Colors.deepPurple[100]),
                const SizedBox(height: 4),
                ProfileInfoItem(
                  icon: Icons.favorite,
                  label: 'Favorit',
                  value: favoriteCandiCount > 0 ? '$favoriteCandiCount' : '',
                  iconColor: Colors.red,
                ),
                const SizedBox(height: 4),
                Divider(color: Colors.deepPurple[100]),
                const SizedBox(height: 20),
                // ProfileActions
                isSignedIn
                    ? TextButton(
                        onPressed: signOut,
                        child: const Text('Sign Out'),
                      )
                    : TextButton(
                        onPressed: signIn,
                        child: const Text('Sign In'),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
```

## Hasil akhir modul

Halaman `ProfileScreen` menampilkan foto melayang dan 3 baris informasi yang berubah saat tombol Sign In / Sign Out ditekan.

Checklist:

- [ ] Sebelum Sign In: nilai Pengguna, Nama, dan Favorit kosong; tombol bertuliskan `Sign In`.
- [ ] Saat `Sign In` ditekan: ikon kamera dan ikon pensil edit muncul, data simulasi terisi, dan tombol berubah jadi `Sign Out`.

Gambaran hasil:

```text
┌────────────────────────┐
│      [Latar Ungu]      │
│         ( 👤 )         │
├────────────────────────┤
│ 🔒 Pengguna : budi     │
│ 👤 Nama     : Budi  ✎  │
│ ❤  Favorit  : 3        │
│      [ Sign Out ]      │
└────────────────────────┘
```


---

# Modul 6: SignInScreen, SignUpScreen & Validasi RegExp

- Tahap: Tahap 6 • Layar Otentikasi
- File utama: `lib/screens/sign_in_screen.dart`
- Ringkasan: Atur ThemeData, bangun Form login & daftar dengan toggle kata sandi serta validasi RegExp 5 kondisi.

Atur tema global warna `deepPurple` di `main.dart`, lalu buat `SignInScreen` dan `SignUpScreen` beserta validasi kompleksitas kata sandi memakai `RegExp`.

## File yang disentuh

| Aksi | Path | Catatan |
| --- | --- | --- |
| UBAH | `lib/main.dart` | Tambahkan appBarTheme dan ColorScheme deepPurple di ThemeData |
| BARU | `lib/screens/sign_in_screen.dart` | Form Sign In, ikon mata toggle, tautan RichText Sign Up |
| BARU | `lib/screens/sign_up_screen.dart` | Form Sign Up, validasi RegExp kata sandi, dan dispose() |

## Langkah Pengerjaan

### 1. Atur ThemeData Global di main.dart

Aksi: **UBAH** • File: `lib/main.dart` • Lokasi: Properti theme: pada MaterialApp

Dengan mengatur `appBarTheme` dan `colorScheme` di `main.dart`, seluruh layar otomatis memakai warna `deepPurple` yang seragam.

**ThemeData di lib/main.dart**

```dart
theme: ThemeData(
  appBarTheme: const AppBarTheme(
    iconTheme: IconThemeData(color: Colors.deepPurple),
    titleTextStyle: TextStyle(
      color: Colors.deepPurple,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  ),
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple).copyWith(
    primary: Colors.deepPurple,
    surface: Colors.deepPurple[50],
  ),
  useMaterial3: true,
),
```

### 2. Buat SignInScreen (Form, Ikon Mata & RichText)

Aksi: **BARU** • File: `lib/screens/sign_in_screen.dart` • Lokasi: Buat file baru di lib/screens/

Bungkus `Form` di dalam `Center > SingleChildScrollView > Padding` agar konten tidak menempel ke tepi dan tidak overflow saat keyboard muncul. Gunakan `RichText` + `TapGestureRecognizer` agar hanya teks *"Daftar di sini."* yang dapat diketuk.

**Potongan Kunci di sign_in_screen.dart**

```dart
// Di TextFormField Kata Sandi:
suffixIcon: IconButton(
  onPressed: () {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  },
  icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
),
obscureText: _obscurePassword,

// Di bawah ElevatedButton Sign In:
RichText(
  text: TextSpan(
    text: 'Belum punya akun? ',
    style: const TextStyle(fontSize: 16, color: Colors.deepPurple),
    children: [
      TextSpan(
        text: 'Daftar di sini.',
        style: const TextStyle(
          color: Colors.blue,
          decoration: TextDecoration.underline,
        ),
        recognizer: TapGestureRecognizer()
          ..onTap = () {
            // Diisi Navigator.pushNamed(context, '/signup') di Modul 8
          },
      ),
    ],
  ),
),
```

_Baris yang disorot (nomor baris di blok kode di atas): 7, 8, 9, 10, 17, 18, 19, 20. Baris hijau: toggle _obscurePassword dengan setState dan RichText tautan Sign Up_

### 3. Buat SignUpScreen dengan Validasi RegExp & dispose()

Aksi: **BARU** • File: `lib/screens/sign_up_screen.dart` • Lokasi: Buat file baru di lib/screens/ (_signUp di atas dispose dan build)

Tambahkan satu `TextFormField` paling atas untuk **Nama** (`_nameController`), lalu implementasikan `_signUp()` untuk memastikan password minimal 8 karakter serta memuat huruf besar, huruf kecil, angka, dan karakter khusus.

**Validasi _signUp() & dispose() di sign_up_screen.dart**

```dart
void _signUp() {
  final String name = _nameController.text.trim();
  final String username = _usernameController.text.trim();
  final String password = _passwordController.text.trim();

  if (password.length < 8 ||
      !password.contains(RegExp(r'[A-Z]')) ||
      !password.contains(RegExp(r'[a-z]')) ||
      !password.contains(RegExp(r'[0-9]')) ||
      !password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
    setState(() {
      _errorText =
          'Minimal 8 karakter, kombinasi [A-Z], [a-z], [0-9], [!@#\$%^&*(),.?":{}|<>]';
    });
    return;
  }
}

@override
void dispose() {
  _nameController.dispose();
  _usernameController.dispose();
  _passwordController.dispose();
  super.dispose();
}
```

_Baris yang disorot (nomor baris di blok kode di atas): 6, 7, 8, 9, 10, 11, 12, 13, 22, 23, 24. Baris hijau: 5 kondisi validasi RegExp + pesan _errorText + dispose seluruh controller_

## Kode lengkap file hasil modul

### `lib/screens/sign_in_screen.dart` (BARU)

Form Sign In (versi UI sebelum SharedPreferences)

```dart
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _errorText = '';
  bool _isSignedIn = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: _usernameController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Pengguna',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: 'Kata Sandi',
                      errorText: _errorText.isNotEmpty ? _errorText : null,
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                    ),
                    obscureText: _obscurePassword,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Sign In'),
                  ),
                  const SizedBox(height: 10),
                  RichText(
                    text: TextSpan(
                      text: 'Belum punya akun? ',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.deepPurple,
                      ),
                      children: [
                        TextSpan(
                          text: 'Daftar di sini.',
                          style: const TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()..onTap = () {},
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

### `lib/screens/sign_up_screen.dart` (BARU)

Form Sign Up dengan validasi password RegExp dan dispose()

```dart
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _errorText = '';
  bool _obscurePassword = true;

  void _signUp() {
    final String name = _nameController.text.trim();
    final String username = _usernameController.text.trim();
    final String password = _passwordController.text.trim();

    if (password.length < 8 ||
        !password.contains(RegExp(r'[A-Z]')) ||
        !password.contains(RegExp(r'[a-z]')) ||
        !password.contains(RegExp(r'[0-9]')) ||
        !password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      setState(() {
        _errorText =
            'Minimal 8 karakter, kombinasi [A-Z], [a-z], [0-9], [!@#\$%^&*(),.?":{}|<>]';
      });
      return;
    }

    setState(() {
      _errorText = '';
    });
    debugPrint('Sign Up valid: $name ($username)');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Nama',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _usernameController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Pengguna',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: 'Kata Sandi',
                      errorText: _errorText.isNotEmpty ? _errorText : null,
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                    ),
                    obscureText: _obscurePassword,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _signUp,
                    child: const Text('Sign Up'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

## Hasil akhir modul

Layar `SignInScreen` dan `SignUpScreen` tampil rapi tanpa overflow keyboard dan siap menerima validasi.

Checklist:

- [ ] AppBar berwarna `deepPurple`, form dapat di-scroll saat keyboard muncul.
- [ ] Menekan ikon mata pada kolom Kata Sandi menampilkan/menyembunyikan karakter.
- [ ] Pada `SignUpScreen`, menekan tombol Sign Up dengan password lemah menampilkan pesan kesalahan merah di bawah kolom Kata Sandi.

Gambaran hasil:

```text
┌────────────────────────┐
│ ← Sign Up              │
│ [Nama                ] │
│ [Nama Pengguna       ] │
│ [Kata Sandi •••••  👁 ] │
│ Minimal 8 karakter...  │
│      ( Sign Up )       │
└────────────────────────┘
```


---

# Modul 7: MainScreen (BottomNavigationBar) & Navigasi Detail

- Tahap: Tahap 7 • Navigasi & Interaksi
- File utama: `lib/main.dart`
- Ringkasan: Satukan Home, Search, Favorite, dan Profile dalam BottomNavigationBar serta aktifkan navigasi ke DetailScreen.

Buat kerangka `FavoriteScreen`, pasang `MainScreen` dengan `BottomNavigationBar` dan daftar `routes` di `main.dart`, lalu aktifkan klik kartu (`InkWell`) serta tombol kembali (`Navigator.pop`).

## File yang disentuh

| Aksi | Path | Catatan |
| --- | --- | --- |
| BARU | `lib/screens/favorite_screen.dart` | Kerangka awal StatefulWidget untuk tab Favorite (dilengkapi di Modul 9) |
| UBAH | `lib/main.dart` | Pasang MainScreen, BottomNavigationBar 4 tab, initialRoute, dan routes |
| UBAH | `lib/widgets/item_card.dart` | Bungkus Card dengan InkWell -> Navigator.push ke DetailScreen |
| UBAH | `lib/screens/detail_screen.dart` | Isi onPressed tombol back dengan Navigator.pop(context) |

## Langkah Pengerjaan

### 1. Buat Kerangka Awal FavoriteScreen

Aksi: **BARU** • File: `lib/screens/favorite_screen.dart` • Lokasi: Buat file baru di lib/screens/ (diisi penuh di Modul 9)

Buat `FavoriteScreen` sebagai `StatefulWidget` sementara agar daftar halaman di `MainScreen` tidak memicu error import.

**lib/screens/favorite_screen.dart (Kerangka)**

```dart
import 'package:flutter/material.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Halaman Favorit')),
    );
  }
}
```

### 2. Pasang MainScreen, BottomNavigationBar & Routes

Aksi: **UBAH** • File: `lib/main.dart` • Lokasi: Ganti home di MyApp menjadi MainScreen() dan tambah class MainScreen di bawah MyApp

Tambahkan `initialRoute: '/'` dan peta `routes` di `MaterialApp` untuk `'/homescreen'`, `'/signin'`, dan `'/signup'`. Lalu buat `MainScreen` yang memelihara `_currentIndex` untuk berpindah antar 4 layar utama.

**Routes & MainScreen di lib/main.dart**

```dart
// Di dalam build() MyApp:
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wisata Candi',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          iconTheme: IconThemeData(color: Colors.deepPurple),
          titleTextStyle: TextStyle(color: Colors.deepPurple, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)
            .copyWith(primary: Colors.deepPurple, surface: Colors.deepPurple[50]),
        useMaterial3: true,
      ),
      home: const MainScreen(),
      initialRoute: '/',
      routes: {
        '/homescreen': (context) => const HomeScreen(),
        '/signin': (context) => const SignInScreen(),
        '/signup': (context) => const SignUpScreen(),
      },
    );

// Di bawah class MyApp:
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final List<Widget> _children = const [
    HomeScreen(),
    SearchScreen(),
    FavoriteScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _children[_currentIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(canvasColor: Colors.deepPurple[50]),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.deepPurple), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search, color: Colors.deepPurple), label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.favorite, color: Colors.deepPurple), label: 'Favorite'),
            BottomNavigationBarItem(icon: Icon(Icons.person, color: Colors.deepPurple), label: 'Profile'),
          ],
          selectedItemColor: Colors.deepPurple,
          unselectedItemColor: Colors.deepPurple[100],
          showUnselectedLabels: true,
        ),
      ),
    );
  }
}
```

_Baris yang disorot (nomor baris di blok kode di atas): 11, 12, 13, 14, 15, 29, 30, 31, 32, 33, 34, 42, 43, 44. Baris hijau: daftar _children 4 tab, routes di MyApp, dan onTap setState_

### 3. Aktifkan Routing ItemCard -> DetailScreen & Tombol Back

Aksi: **UBAH** • File: `lib/widgets/item_card.dart & lib/screens/detail_screen.dart` • Lokasi: 1) ItemCard.build() bungkus Card dengan InkWell  2) DetailScreen pada IconButton panah kembali

`InkWell` memberi efek riak (*ink splash*) Material saat kartu diketuk dan mengeksekusi `Navigator.push`. Di `DetailScreen`, isi tombol kembali dengan `Navigator.pop(context)`.

**item_card.dart & detail_screen.dart**

```dart
// 1. Di lib/widgets/item_card.dart -> ganti return Card(...) dengan:
return InkWell(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailScreen(candi: candi)),
    );
  },
  child: Card(
    // ... isi Card tetap sama
  ),
);

// 2. Di lib/screens/detail_screen.dart -> pada tombol back kustom:
child: IconButton(
  onPressed: () {
    Navigator.pop(context);
  },
  icon: const Icon(Icons.arrow_back),
),
```

_Baris yang disorot (nomor baris di blok kode di atas): 2, 3, 4, 5, 6, 7, 8, 9, 15, 16, 17. Baris hijau: InkWell di item_card.dart dan Navigator.pop di detail_screen.dart_

## Kode lengkap file hasil modul

### `lib/main.dart` (UBAH)

MainScreen, BottomNavigationBar 4 tab, dan routes

```dart
import 'package:flutter/material.dart';
import 'package:wisata_candi/screens/favorite_screen.dart';
import 'package:wisata_candi/screens/home_screen.dart';
import 'package:wisata_candi/screens/profile_screen.dart';
import 'package:wisata_candi/screens/search_screen.dart';
import 'package:wisata_candi/screens/sign_in_screen.dart';
import 'package:wisata_candi/screens/sign_up_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wisata Candi',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          iconTheme: IconThemeData(color: Colors.deepPurple),
          titleTextStyle: TextStyle(
            color: Colors.deepPurple,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)
            .copyWith(primary: Colors.deepPurple, surface: Colors.deepPurple[50]),
        useMaterial3: true,
      ),
      home: const MainScreen(),
      initialRoute: '/',
      routes: {
        '/homescreen': (context) => const HomeScreen(),
        '/signin': (context) => const SignInScreen(),
        '/signup': (context) => const SignUpScreen(),
      },
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final List<Widget> _children = const [
    HomeScreen(),
    SearchScreen(),
    FavoriteScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _children[_currentIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(canvasColor: Colors.deepPurple[50]),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, color: Colors.deepPurple),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search, color: Colors.deepPurple),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite, color: Colors.deepPurple),
              label: 'Favorite',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person, color: Colors.deepPurple),
              label: 'Profile',
            ),
          ],
          selectedItemColor: Colors.deepPurple,
          unselectedItemColor: Colors.deepPurple[100],
          showUnselectedLabels: true,
        ),
      ),
    );
  }
}
```

### `lib/widgets/item_card.dart` (UBAH)

ItemCard lengkap dengan InkWell ke DetailScreen

```dart
import 'package:flutter/material.dart';
import 'package:wisata_candi/models/candi.dart';
import 'package:wisata_candi/screens/detail_screen.dart';

class ItemCard extends StatelessWidget {
  final Candi candi;

  const ItemCard({super.key, required this.candi});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailScreen(candi: candi)),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        margin: const EdgeInsets.all(4),
        elevation: 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  candi.imageAsset,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16, top: 8),
              child: Text(
                candi.name,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16, bottom: 8),
              child: Text(candi.type, style: const TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }
}
```

## Hasil akhir modul

Aplikasi Wisata Candi kini terhubung oleh bilah navigasi bawah (`BottomNavigationBar`) 4 tab.

Checklist:

- [ ] Mengetuk tab Home, Search, Favorite, dan Profile berpindah antar layar dengan mulus.
- [ ] Mengetuk kartu candi di Home memunculkan efek ripple `InkWell` dan membuka `DetailScreen`.
- [ ] Tombol panah kembali (`←`) di pojok kiri atas `DetailScreen` mengembalikan pengguna ke layar sebelumnya.

Gambaran hasil:

```text
┌────────────────────────┐
│ HomeScreen             │
│ [Borobudur] ──tap──►   │  DetailScreen
│   DetailScreen (←) ──► │  (kembali)
├────────────────────────┤
│ 🏠   🔍    ❤    👤    │
│ Home Search Fav  Prof  │
└────────────────────────┘
```


---

# Modul 8: SharedPreferences & Enkripsi AES pada Akun

- Tahap: Tahap 8 • Penyimpanan Lokal & Keamanan
- File utama: `lib/screens/sign_up_screen.dart`
- Ringkasan: Enkripsi kredensial saat Sign Up, verifikasi dekripsi saat Sign In, dan tampilkan/edit profil dari SharedPreferences.

Hubungkan alur **Profile → Sign In → Sign Up** secara nyata menggunakan `shared_preferences` dan paket `encrypt` (AES), sehingga data akun aman tersimpan di penyimpanan lokal perangkat.

## File yang disentuh

| Aksi | Path | Catatan |
| --- | --- | --- |
| KONFIG | `pubspec.yaml` | Tambahkan shared_preferences dan encrypt |
| UBAH | `lib/screens/sign_up_screen.dart` | Enkripsi AES name, username, password + key & iv ke SharedPreferences |
| UBAH | `lib/screens/sign_in_screen.dart` | Dekripsi data dari SharedPreferences dan simpan flag isSignedIn |
| UBAH | `lib/screens/profile_screen.dart` | Muat data terdekripsi, hubungkan signIn ke /signin, lengkapi signOut & editFullName |

## Pasang Paket SharedPreferences & Encrypt

```bash
flutter pub add shared_preferences encrypt
```

## Langkah Pengerjaan

### 1. Enkripsi Data Sign Up ke SharedPreferences

Aksi: **UBAH** • File: `lib/screens/sign_up_screen.dart` • Lokasi: Impor paket di atas file, lalu modifikasi _signUp() menjadi async

Setelah password lolos validasi `RegExp`, buat `key` dan `iv`, enkripsi `name`, `username`, dan `password` memakai AES, lalu simpan ke `SharedPreferences` dalam format `.base64`. Wajib ikut menyimpan `key` dan `iv` agar bisa didekripsi saat Sign In.

> **Key dan IV wajib disimpan** (warning): Jika `key` dan `iv` tidak disimpan ke `SharedPreferences`, proses dekripsi di `SignInScreen` akan menghasilkan teks acak atau error karena kunci berbeda.

**Modifikasi _signUp() di sign_up_screen.dart**

```dart
// Tambahkan di bagian atas file:
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:shared_preferences/shared_preferences.dart';

// Di dalam _signUp() async, tepat setelah blok if validasi password:
final SharedPreferences prefs = await SharedPreferences.getInstance();

if (name.isNotEmpty && username.isNotEmpty && password.isNotEmpty) {
  final encrypt.Key key = encrypt.Key.fromLength(32);
  final iv = encrypt.IV.fromLength(16);

  final encrypter = encrypt.Encrypter(encrypt.AES(key));
  final encryptedName = encrypter.encrypt(name, iv: iv);
  final encryptedUsername = encrypter.encrypt(username, iv: iv);
  final encryptedPassword = encrypter.encrypt(password, iv: iv);

  await prefs.setString('fullname', encryptedName.base64);
  await prefs.setString('username', encryptedUsername.base64);
  await prefs.setString('password', encryptedPassword.base64);
  await prefs.setString('key', key.base64);
  await prefs.setString('iv', iv.base64);

  if (mounted) {
    Navigator.pushReplacementNamed(context, '/signin');
  }
}
```

_Baris yang disorot (nomor baris di blok kode di atas): 1, 8, 9, 10, 12, 13, 14, 15, 16, 17, 18, 22, 23. Baris hijau: enkripsi AES + penyimpanan key/iv + navigasi pushReplacementNamed ke /signin_

### 2. Dekripsi & Verifikasi Login di SignInScreen

Aksi: **UBAH** • File: `lib/screens/sign_in_screen.dart` • Lokasi: Tambahkan _retrieveAndDecryptDataFromPrefs & _signIn() di _SignInScreenState; hubungkan ke ElevatedButton & RichText

Ambil `username`, `password`, `key`, dan `iv` dari `SharedPreferences`, dekripsi dengan `decrypt64`, lalu cocokkan dengan input pengguna. Jika cocok, simpan `isSignedIn = true`, bersihkan stack navigasi (`popUntil`), dan arahkan ke `'/'`. Jangan lupa isi `onTap` `RichText` dengan `Navigator.pushNamed(context, '/signup')`.

**_retrieveAndDecryptDataFromPrefs & _signIn() di sign_in_screen.dart**

```dart
Future<Map<String, String>> _retrieveAndDecryptDataFromPrefs(
  SharedPreferences prefs,
) async {
  final encryptedUsername = prefs.getString('username') ?? '';
  final encryptedPassword = prefs.getString('password') ?? '';
  final keyString = prefs.getString('key') ?? '';
  final ivString = prefs.getString('iv') ?? '';

  if (encryptedUsername.isEmpty || keyString.isEmpty || ivString.isEmpty) {
    return {};
  }

  final encrypt.Key key = encrypt.Key.fromBase64(keyString);
  final iv = encrypt.IV.fromBase64(ivString);
  final encrypter = encrypt.Encrypter(encrypt.AES(key));

  return {
    'username': encrypter.decrypt64(encryptedUsername, iv: iv),
    'password': encrypter.decrypt64(encryptedPassword, iv: iv),
  };
}

void _signIn() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final String enteredUsername = _usernameController.text.trim();
  final String enteredPassword = _passwordController.text.trim();

  if (enteredUsername.isEmpty || enteredPassword.isEmpty) {
    setState(() => _errorText = 'Nama pengguna dan kata sandi harus diisi.');
    return;
  }

  final data = await _retrieveAndDecryptDataFromPrefs(prefs);
  if (data.isEmpty) {
    setState(() => _errorText = 'Pengguna belum terdaftar. Silakan daftar terlebih dahulu.');
    return;
  }

  if (enteredUsername == data['username'] && enteredPassword == data['password']) {
    await prefs.setBool('isSignedIn', true);
    setState(() {
      _errorText = '';
      _isSignedIn = true;
    });
    if (!mounted) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
    Navigator.pushReplacementNamed(context, '/');
  } else {
    setState(() => _errorText = 'Nama pengguna atau kata sandi salah.');
  }
}
```

_Baris yang disorot (nomor baris di blok kode di atas): 11, 12, 14, 15, 16, 42, 43, 44, 46, 48. Baris hijau: dekripsi Base64, simpan isSignedIn, popUntil, dan navigasi ke /_

### 3. Hubungkan ProfileScreen (Muat Data, Edit Nama & Sign Out)

Aksi: **UBAH** • File: `lib/screens/profile_screen.dart` • Lokasi: Di dalam _ProfileScreenState: tambah initState() + _loadUserData(), serta perbarui signIn(), signOut(), dan editFullName()

Hapus data dummy `'budi'`. Saat `ProfileScreen` dibuka (`initState`), baca status `isSignedIn`, dekripsi `fullname` dan `username`, serta hitung jumlah candi favorit dari `SharedPreferences`. Ubah `signIn()` menjadi navigasi ke `'/signin'`.

**Method di _ProfileScreenState (profile_screen.dart)**

```dart
@override
void initState() {
  super.initState();
  _loadUserData();
}

Future<void> _loadUserData() async {
  final prefs = await SharedPreferences.getInstance();
  final signedIn = prefs.getBool('isSignedIn') ?? false;
  if (!signedIn) {
    setState(() => isSignedIn = false);
    return;
  }

  final encFull = prefs.getString('fullname') ?? '';
  final encUser = prefs.getString('username') ?? '';
  final keyStr = prefs.getString('key') ?? '';
  final ivStr = prefs.getString('iv') ?? '';

  String decFull = '';
  String decUser = '';
  if (keyStr.isNotEmpty && ivStr.isNotEmpty && encUser.isNotEmpty) {
    final encrypter = encrypt.Encrypter(encrypt.AES(encrypt.Key.fromBase64(keyStr)));
    final iv = encrypt.IV.fromBase64(ivStr);
    if (encFull.isNotEmpty) decFull = encrypter.decrypt64(encFull, iv: iv);
    decUser = encrypter.decrypt64(encUser, iv: iv);
  }

  int favCount = 0;
  for (final candi in candiList) {
    if (prefs.getBool('favorite_${candi.name}') ?? false) favCount++;
  }

  setState(() {
    isSignedIn = true;
    fullName = decFull;
    userName = decUser;
    favoriteCandiCount = favCount;
  });
}

void signIn() {
  Navigator.pushNamed(context, '/signin');
}

Future<void> signOut() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isSignedIn', false);
  await prefs.setString('fullname', '');
  await prefs.setString('username', '');
  await prefs.setString('password', '');
  setState(() {
    isSignedIn = false;
    fullName = '';
    userName = '';
    favoriteCandiCount = 0;
  });
}
```

_Baris yang disorot (nomor baris di blok kode di atas): 2, 3, 21, 22, 23, 35, 36, 48, 49, 50. Baris hijau: _loadUserData() memuat data terdekripsi & hitungan favorit; signOut() mereset kredensial_

## Kode lengkap file hasil modul

### `lib/screens/sign_up_screen.dart` (UBAH)

SignUpScreen lengkap dengan validasi RegExp + enkripsi AES + SharedPreferences

```dart
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _errorText = '';
  bool _obscurePassword = true;

  void _signUp() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String name = _nameController.text.trim();
    final String username = _usernameController.text.trim();
    final String password = _passwordController.text.trim();

    if (password.length < 8 ||
        !password.contains(RegExp(r'[A-Z]')) ||
        !password.contains(RegExp(r'[a-z]')) ||
        !password.contains(RegExp(r'[0-9]')) ||
        !password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      setState(() {
        _errorText =
            'Minimal 8 karakter, kombinasi [A-Z], [a-z], [0-9], [!@#\$%^&*(),.?":{}|<>]';
      });
      return;
    }

    if (name.isNotEmpty && username.isNotEmpty && password.isNotEmpty) {
      final encrypt.Key key = encrypt.Key.fromLength(32);
      final iv = encrypt.IV.fromLength(16);

      final encrypter = encrypt.Encrypter(encrypt.AES(key));
      final encryptedName = encrypter.encrypt(name, iv: iv);
      final encryptedUsername = encrypter.encrypt(username, iv: iv);
      final encryptedPassword = encrypter.encrypt(password, iv: iv);

      await prefs.setString('fullname', encryptedName.base64);
      await prefs.setString('username', encryptedUsername.base64);
      await prefs.setString('password', encryptedPassword.base64);
      await prefs.setString('key', key.base64);
      await prefs.setString('iv', iv.base64);

      if (mounted) {
        Navigator.pushReplacementNamed(context, '/signin');
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Nama',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _usernameController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Pengguna',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: 'Kata Sandi',
                      errorText: _errorText.isNotEmpty ? _errorText : null,
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                    ),
                    obscureText: _obscurePassword,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _signUp,
                    child: const Text('Sign Up'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

### `lib/screens/sign_in_screen.dart` (UBAH)

SignInScreen lengkap dengan dekripsi SharedPreferences & navigasi ke /signup

```dart
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _errorText = '';
  bool _isSignedIn = false;
  bool _obscurePassword = true;

  Future<Map<String, String>> _retrieveAndDecryptDataFromPrefs(
    SharedPreferences prefs,
  ) async {
    final encryptedUsername = prefs.getString('username') ?? '';
    final encryptedPassword = prefs.getString('password') ?? '';
    final keyString = prefs.getString('key') ?? '';
    final ivString = prefs.getString('iv') ?? '';

    if (encryptedUsername.isEmpty || keyString.isEmpty || ivString.isEmpty) {
      return {};
    }

    final encrypt.Key key = encrypt.Key.fromBase64(keyString);
    final iv = encrypt.IV.fromBase64(ivString);
    final encrypter = encrypt.Encrypter(encrypt.AES(key));

    return {
      'username': encrypter.decrypt64(encryptedUsername, iv: iv),
      'password': encrypter.decrypt64(encryptedPassword, iv: iv),
    };
  }

  void _signIn() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String enteredUsername = _usernameController.text.trim();
    final String enteredPassword = _passwordController.text.trim();

    if (enteredUsername.isEmpty || enteredPassword.isEmpty) {
      setState(() => _errorText = 'Nama pengguna dan kata sandi harus diisi.');
      return;
    }

    final data = await _retrieveAndDecryptDataFromPrefs(prefs);
    if (data.isEmpty) {
      setState(() {
        _errorText = 'Pengguna belum terdaftar. Silakan daftar terlebih dahulu.';
      });
      return;
    }

    if (enteredUsername == data['username'] &&
        enteredPassword == data['password']) {
      await prefs.setBool('isSignedIn', true);
      setState(() {
        _errorText = '';
        _isSignedIn = true;
      });
      if (!mounted) return;
      Navigator.of(context).popUntil((route) => route.isFirst);
      Navigator.pushReplacementNamed(context, '/');
    } else {
      setState(() => _errorText = 'Nama pengguna atau kata sandi salah.');
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: _usernameController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Pengguna',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: 'Kata Sandi',
                      errorText: _errorText.isNotEmpty ? _errorText : null,
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                    ),
                    obscureText: _obscurePassword,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _signIn,
                    child: const Text('Sign In'),
                  ),
                  const SizedBox(height: 10),
                  RichText(
                    text: TextSpan(
                      text: 'Belum punya akun? ',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.deepPurple,
                      ),
                      children: [
                        TextSpan(
                          text: 'Daftar di sini.',
                          style: const TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushNamed(context, '/signup');
                            },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

### `lib/screens/profile_screen.dart` (UBAH)

ProfileScreen lengkap membaca SharedPreferences, editFullName terenkripsi, & signOut

```dart
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wisata_candi/data/candi_data.dart';
import 'package:wisata_candi/widgets/profile_info_item.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isSignedIn = false;
  String fullName = '';
  String userName = '';
  int favoriteCandiCount = 0;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final signedIn = prefs.getBool('isSignedIn') ?? false;
    if (!signedIn) {
      setState(() {
        isSignedIn = false;
        fullName = '';
        userName = '';
        favoriteCandiCount = 0;
      });
      return;
    }

    final encFull = prefs.getString('fullname') ?? '';
    final encUser = prefs.getString('username') ?? '';
    final keyStr = prefs.getString('key') ?? '';
    final ivStr = prefs.getString('iv') ?? '';

    String decFull = '';
    String decUser = '';
    if (keyStr.isNotEmpty && ivStr.isNotEmpty && encUser.isNotEmpty) {
      final encrypter = encrypt.Encrypter(
        encrypt.AES(encrypt.Key.fromBase64(keyStr)),
      );
      final iv = encrypt.IV.fromBase64(ivStr);
      if (encFull.isNotEmpty) decFull = encrypter.decrypt64(encFull, iv: iv);
      decUser = encrypter.decrypt64(encUser, iv: iv);
    }

    int favCount = 0;
    for (final candi in candiList) {
      if (prefs.getBool('favorite_${candi.name}') ?? false) favCount++;
    }

    setState(() {
      isSignedIn = true;
      fullName = decFull;
      userName = decUser;
      favoriteCandiCount = favCount;
    });
  }

  void signIn() {
    Navigator.pushNamed(context, '/signin');
  }

  Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isSignedIn', false);
    await prefs.setString('fullname', '');
    await prefs.setString('username', '');
    await prefs.setString('password', '');
    setState(() {
      isSignedIn = false;
      fullName = '';
      userName = '';
      favoriteCandiCount = 0;
    });
  }

  Future<void> _editFullName() async {
    final controller = TextEditingController(text: fullName);
    final newName = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ubah Nama Lengkap'),
        content: TextField(controller: controller),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );

    if (newName == null || newName.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    final keyStr = prefs.getString('key') ?? '';
    final ivStr = prefs.getString('iv') ?? '';
    if (keyStr.isNotEmpty && ivStr.isNotEmpty) {
      final encrypter = encrypt.Encrypter(
        encrypt.AES(encrypt.Key.fromBase64(keyStr)),
      );
      final iv = encrypt.IV.fromBase64(ivStr);
      await prefs.setString('fullname', encrypter.encrypt(newName, iv: iv).base64);
      setState(() => fullName = newName);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            color: Colors.deepPurple,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 200 - 50),
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.deepPurple,
                              width: 2,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: const CircleAvatar(
                            radius: 50,
                            backgroundImage: AssetImage(
                              'images/placeholder_image.png',
                            ),
                          ),
                        ),
                        if (isSignedIn)
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.camera_alt,
                              color: Colors.deepPurple[50],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Divider(color: Colors.deepPurple[100]),
                const SizedBox(height: 4),
                ProfileInfoItem(
                  icon: Icons.lock,
                  label: 'Pengguna',
                  value: userName,
                  iconColor: Colors.amber,
                ),
                const SizedBox(height: 4),
                Divider(color: Colors.deepPurple[100]),
                const SizedBox(height: 4),
                ProfileInfoItem(
                  icon: Icons.person,
                  label: 'Nama',
                  value: fullName,
                  showEditIcon: isSignedIn,
                  onEditPressed: _editFullName,
                  iconColor: Colors.blue,
                ),
                const SizedBox(height: 4),
                Divider(color: Colors.deepPurple[100]),
                const SizedBox(height: 4),
                ProfileInfoItem(
                  icon: Icons.favorite,
                  label: 'Favorit',
                  value: favoriteCandiCount > 0 ? '$favoriteCandiCount' : '',
                  iconColor: Colors.red,
                ),
                const SizedBox(height: 4),
                Divider(color: Colors.deepPurple[100]),
                const SizedBox(height: 20),
                isSignedIn
                    ? TextButton(
                        onPressed: signOut,
                        child: const Text('Sign Out'),
                      )
                    : TextButton(
                        onPressed: signIn,
                        child: const Text('Sign In'),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
```

## Hasil akhir modul

Alur registrasi, login, dan profil tersambung ke `SharedPreferences` dengan enkripsi AES.

Checklist:

- [ ] Buka tab **Profile** → tekan **Sign In** → tekan *"Daftar di sini."* untuk membuka **Sign Up**.
- [ ] Daftar akun baru dengan nama, username, dan password sesuai ketentuan `RegExp` → otomatis diarahkan ke **Sign In**.
- [ ] Login dengan akun tersebut → kembali ke layar utama dan tab **Profile** langsung menampilkan nama lengkap serta username hasil dekripsi.
- [ ] Menekan ikon pensil pada baris Nama memungkinkan edit nama lengkap secara persisten; menekan **Sign Out** menghapus status login.

Gambaran hasil:

```text
Profile (Sign In) ──► SignInScreen ──► SignUpScreen
     ▲                                      │
     └──── login cocok (AES decrypt) ◄──────┘
           (SharedPreferences: isSignedIn=true)
```


---

# Modul 9: Favorit Persisten: DetailScreen & FavoriteScreen

- Tahap: Tahap 9 • Fitur Favorit
- File utama: `lib/screens/favorite_screen.dart`
- Ringkasan: Simpan status favorit candi per item ke SharedPreferences dan tampilkan daftarnya di FavoriteScreen.

Ubah `DetailScreen` menjadi `StatefulWidget` untuk menyimpan status favorit ke `SharedPreferences`, lalu lengkapi `FavoriteScreen` agar menampilkan seluruh candi yang sudah difavoritkan.

## File yang disentuh

| Aksi | Path | Catatan |
| --- | --- | --- |
| UBAH | `lib/screens/detail_screen.dart` | Konversi ke StatefulWidget + _checkSignInStatus, _loadFavoriteStatus, _toggleFavorite |
| UBAH | `lib/screens/favorite_screen.dart` | Muat daftar candi favorit dari SharedPreferences dalam GridView 2 kolom |

## Langkah Pengerjaan

### 1. Konversi DetailScreen ke StatefulWidget & Cek Status

Aksi: **UBAH** • File: `lib/screens/detail_screen.dart` • Lokasi: Klik kanan DetailScreen -> Convert to StatefulWidget, lalu tambah method di _DetailScreenState

Tambahkan `isFavorite` dan `isSignedIn`. Saat `initState()` dipanggil, cek kedua status dari `SharedPreferences` dengan key `'isSignedIn'` dan `'favorite_${widget.candi.name}'`.

**State & _toggleFavorite di detail_screen.dart**

```dart
bool isFavorite = false;
bool isSignedIn = false;

@override
void initState() {
  super.initState();
  _checkSignInStatus();
  _loadFavoriteStatus();
}

void _checkSignInStatus() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool signedIn = prefs.getBool('isSignedIn') ?? false;
  setState(() => isSignedIn = signedIn);
}

void _loadFavoriteStatus() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool favorite = prefs.getBool('favorite_${widget.candi.name}') ?? false;
  setState(() => isFavorite = favorite);
}

Future<void> _toggleFavorite() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  if (!isSignedIn) {
    if (mounted) Navigator.pushReplacementNamed(context, '/signin');
    return;
  }

  bool favoriteStatus = !isFavorite;
  await prefs.setBool('favorite_${widget.candi.name}', favoriteStatus);
  setState(() => isFavorite = favoriteStatus);
}
```

_Baris yang disorot (nomor baris di blok kode di atas): 6, 7, 8, 12, 19, 27, 28, 29, 30, 31. Baris hijau: inisialisasi _checkSignInStatus & _loadFavoriteStatus di initState()_

### 2. Hubungkan Tombol Hati pada DetailScreen

Aksi: **UBAH** • File: `lib/screens/detail_screen.dart` • Lokasi: Di dalam build() pada Row Info Atas (sebelah Text(widget.candi.name))

Karena sudah menjadi `StatefulWidget`, ubah referensi `candi.` di `build()` menjadi `widget.candi.`, lalu pasang `_toggleFavorite` pada ikon hati.

**IconButton Favorit di detail_screen.dart**

```dart
IconButton(
  onPressed: _toggleFavorite,
  icon: Icon(
    isSignedIn && isFavorite ? Icons.favorite : Icons.favorite_border,
    color: isSignedIn && isFavorite ? Colors.red : null,
  ),
),
```

_Baris yang disorot (nomor baris di blok kode di atas): 2, 5, 6, 7, 8_

### 3. Lengkapi FavoriteScreen dari SharedPreferences

Aksi: **UBAH** • File: `lib/screens/favorite_screen.dart` • Lokasi: Ganti Placeholder Scaffold di _FavoriteScreenState

Saat layar dimuat (`initState`), periksa `isSignedIn` lalu saring `candiList` berdasarkan key `favorite_${candi.name}`. Ketika pengguna mengetuk kartu dan kembali dari `DetailScreen`, panggil `_loadFavoriteCandis()` lagi lewat `.then((_) => ...)` agar daftar langsung terbarui.

**Logika Muat & Grid di favorite_screen.dart**

```dart
Future<void> _loadFavoriteCandis() async {
  final prefs = await SharedPreferences.getInstance();
  final signedIn = prefs.getBool('isSignedIn') ?? false;
  if (!signedIn) {
    setState(() {
      _isSignedIn = false;
      _favoriteCandis = [];
    });
    return;
  }

  final List<Candi> favorites = [];
  for (final candi in candiList) {
    if (prefs.getBool('favorite_${candi.name}') ?? false) {
      favorites.add(candi);
    }
  }

  setState(() {
    _isSignedIn = true;
    _favoriteCandis = favorites;
  });
}
```

_Baris yang disorot (nomor baris di blok kode di atas): 12, 13, 14, 15, 38, 39. Baris hijau: filter candiList dari SharedPreferences & auto-refresh setelah kembali dari DetailScreen_

## Kode lengkap file hasil modul

### `lib/screens/detail_screen.dart` (UBAH)

DetailScreen sebagai StatefulWidget dengan favorit persisten di SharedPreferences

```dart
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wisata_candi/models/candi.dart';

class DetailScreen extends StatefulWidget {
  final Candi candi;

  const DetailScreen({super.key, required this.candi});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool isFavorite = false;
  bool isSignedIn = false;

  @override
  void initState() {
    super.initState();
    _checkSignInStatus();
    _loadFavoriteStatus();
  }

  void _checkSignInStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool signedIn = prefs.getBool('isSignedIn') ?? false;
    setState(() => isSignedIn = signedIn);
  }

  void _loadFavoriteStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool favorite = prefs.getBool('favorite_${widget.candi.name}') ?? false;
    setState(() => isFavorite = favorite);
  }

  Future<void> _toggleFavorite() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (!isSignedIn) {
      if (mounted) Navigator.pushReplacementNamed(context, '/signin');
      return;
    }

    bool favoriteStatus = !isFavorite;
    await prefs.setBool('favorite_${widget.candi.name}', favoriteStatus);
    setState(() => isFavorite = favoriteStatus);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // DetailHeader
            Stack(
              children: [
                // image utama (Hero ditambahkan di Modul 10)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      widget.candi.imageAsset,
                      width: double.infinity,
                      height: 300,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // tombol back kustom
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 32,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.deepPurple[100]?.withValues(alpha: 0.8),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.arrow_back),
                    ),
                  ),
                ),
              ],
            ),
            // DetailInfo
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.candi.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: _toggleFavorite,
                        icon: Icon(
                          isSignedIn && isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isSignedIn && isFavorite ? Colors.red : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.place, color: Colors.red),
                      const SizedBox(width: 8),
                      const SizedBox(
                        width: 70,
                        child: Text(
                          'Lokasi',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(': ${widget.candi.location}'),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.calendar_month, color: Colors.blue),
                      const SizedBox(width: 8),
                      const SizedBox(
                        width: 70,
                        child: Text(
                          'Dibangun',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(': ${widget.candi.built}'),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.house, color: Colors.green),
                      const SizedBox(width: 8),
                      const SizedBox(
                        width: 70,
                        child: Text(
                          'Tipe',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(': ${widget.candi.type}'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Divider(color: Colors.deepPurple.shade100),
                  const SizedBox(height: 16),
                  const Text(
                    'Deskripsi',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(widget.candi.description),
                ],
              ),
            ),
            // DetailGallery
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Divider(color: Colors.deepPurple.shade100),
                  const Text(
                    'Galeri',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.candi.imageUrls.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.deepPurple.shade100,
                                width: 2,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: CachedNetworkImage(
                                imageUrl: widget.candi.imageUrls[index],
                                width: 120,
                                height: 120,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  width: 120,
                                  height: 120,
                                  color: Colors.deepPurple[50],
                                ),
                                errorWidget: (context, url, error) =>
                                    const Icon(Icons.error),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Tap untuk memperbesar',
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

### `lib/screens/favorite_screen.dart` (UBAH)

FavoriteScreen lengkap menampilkan candi yang difavoritkan dari SharedPreferences

```dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wisata_candi/data/candi_data.dart';
import 'package:wisata_candi/models/candi.dart';
import 'package:wisata_candi/screens/detail_screen.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  bool _isSignedIn = false;
  List<Candi> _favoriteCandis = [];

  @override
  void initState() {
    super.initState();
    _loadFavoriteCandis();
  }

  Future<void> _loadFavoriteCandis() async {
    final prefs = await SharedPreferences.getInstance();
    final signedIn = prefs.getBool('isSignedIn') ?? false;
    if (!signedIn) {
      setState(() {
        _isSignedIn = false;
        _favoriteCandis = [];
      });
      return;
    }

    final List<Candi> favorites = [];
    for (final candi in candiList) {
      if (prefs.getBool('favorite_${candi.name}') ?? false) {
        favorites.add(candi);
      }
    }

    setState(() {
      _isSignedIn = true;
      _favoriteCandis = favorites;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Candi Favorit')),
      body: !_isSignedIn
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Silakan Sign In untuk melihat candi favorit.'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/signin');
                    },
                    child: const Text('Sign In'),
                  ),
                ],
              ),
            )
          : _favoriteCandis.isEmpty
              ? const Center(
                  child: Text('Belum ada candi yang ditambahkan ke favorit.'),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  itemCount: _favoriteCandis.length,
                  itemBuilder: (context, index) {
                    final candi = _favoriteCandis[index];
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(candi: candi),
                          ),
                        ).then((_) => _loadFavoriteCandis());
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        margin: const EdgeInsets.all(4),
                        elevation: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.asset(
                                  candi.imageAsset,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 16, top: 8),
                              child: Text(
                                candi.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 16, bottom: 8),
                              child: Text(
                                candi.type,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
```

## Hasil akhir modul

Status favorit tersimpan permanen per candi dan tampil langsung di tab **Favorite** maupun jumlah favorit di **Profile**.

Checklist:

- [ ] Jika belum Sign In, menekan ♥ di `DetailScreen` otomatis mengarahkan ke `SignInScreen`, dan tab **Favorite** menampilkan tombol Sign In.
- [ ] Setelah Sign In, menekan ♥ mengubah ikon jadi merah penuh (`Icons.favorite`) dan tetap merah meski aplikasi ditutup lalu dibuka ulang.
- [ ] Tab **Favorite** menampilkan grid candi yang ditandai ♥; jika favorit dibatalkan dari detail lalu kembali, daftar otomatis diperbarui.

Gambaran hasil:

```text
┌────────────────────────┐
│ Candi Favorit          │
├───────────┬────────────┤
│ [Gambar]  │            │
│ Borobudur │  (sinkron  │
│ Buddha    │  dg Profil)│
└───────────┴────────────┘
```


---

# Modul 10: Hero Animation & Uji Alur Lengkap

- Tahap: Tahap 10 • Sentuhan Akhir
- File utama: `lib/widgets/item_card.dart`
- Ringkasan: Tambahkan transisi gambar Hero yang mulus dari Home, Search, dan Favorite ke DetailScreen.

Pasang widget `Hero` dengan `tag` yang sama (`candi.imageAsset`) pada sumber navigasi (`ItemCard`, `SearchScreen`, `FavoriteScreen`) dan tujuan (`DetailScreen`) agar foto candi membesar secara mulus saat berpindah layar.

## File yang disentuh

| Aksi | Path | Catatan |
| --- | --- | --- |
| UBAH | `lib/widgets/item_card.dart` | Bungkus ClipRRect dengan Hero(tag: candi.imageAsset) |
| UBAH | `lib/screens/search_screen.dart` | Bungkus ClipRRect gambar daftar dengan Hero(tag: candi.imageAsset) |
| UBAH | `lib/screens/favorite_screen.dart` | Bungkus ClipRRect gambar favorit dengan Hero(tag: candi.imageAsset) |
| UBAH | `lib/screens/detail_screen.dart` | Bungkus Padding gambar utama dengan Hero(tag: widget.candi.imageAsset) |

## Langkah Pengerjaan

### 1. Pasang Hero pada Sumber (ItemCard, SearchScreen, FavoriteScreen)

Aksi: **UBAH** • File: `lib/widgets/item_card.dart` • Lokasi: Di dalam Expanded pada ItemCard (juga terapkan pola sama di ClipRRect SearchScreen & FavoriteScreen)

Syarat utama `Hero` hanya dua: gunakan widget `Hero` di layar asal dan layar tujuan, dan pastikan properti `tag` keduanya bernilai **persis sama** (di sini `candi.imageAsset`).

**Hero di ItemCard (item_card.dart)**

```dart
Expanded(
  child: Hero(
    tag: candi.imageAsset,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset(
        candi.imageAsset,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    ),
  ),
),
```

_Baris yang disorot (nomor baris di blok kode di atas): 2, 3, 4. Baris hijau: Hero membungkus ClipRRect dengan tag candi.imageAsset_

### 2. Pasang Hero pada Tujuan (DetailScreen)

Aksi: **UBAH** • File: `lib/screens/detail_screen.dart` • Lokasi: Di dalam Stack DetailHeader -> bungkus Padding gambar utama

Pasang `Hero` dengan `tag: widget.candi.imageAsset` agar Flutter mencocokkannya dengan kartu yang baru diketuk.

**Hero di DetailScreen (detail_screen.dart)**

```dart
Stack(
  children: [
    Hero(
      tag: widget.candi.imageAsset,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(
            widget.candi.imageAsset,
            width: double.infinity,
            height: 300,
            fit: BoxFit.cover,
          ),
        ),
      ),
    ),
    // tombol back kustom ...
  ],
),
```

_Baris yang disorot (nomor baris di blok kode di atas): 3, 4, 5. Baris hijau: Hero membungkus Padding gambar utama dengan tag yang sama_

### 3. Pengujian Alur Aplikasi Lengkap

Aksi: **KONFIG** • File: `Aplikasi Wisata Candi` • Lokasi: Jalankan ulang aplikasi (Hot Restart) dan uji seluruh alur dari awal

Pastikan tidak ada error merah di Debug Console saat menjalankan 5 skenario uji berikut:

1. Buka tab **Home**, ketuk satu candi → foto membesar mulus ke `DetailScreen`, lalu tekan `←` untuk kembali.
2. Buka tab **Search**, ketik nama/lokasi candi → daftar tersaring, ketuk hasil → foto membesar ke `DetailScreen`.
3. Buka tab **Profile** → **Sign In** → **Daftar di sini.** → buat akun dengan password kombinasi valid.
4. Login dengan akun yang baru dibuat → cek nama & username muncul di **Profile**, coba ubah nama lewat ikon pensil.
5. Masuk ke 2 candi lalu tekan ♥ → cek tab **Favorite** menampilkan 2 candi dan angka Favorit di **Profile** bernilai `2`.

## Kode lengkap file hasil modul

### `lib/widgets/item_card.dart` (UBAH)

Versi final ItemCard dengan InkWell + Hero Animation

```dart
import 'package:flutter/material.dart';
import 'package:wisata_candi/models/candi.dart';
import 'package:wisata_candi/screens/detail_screen.dart';

class ItemCard extends StatelessWidget {
  final Candi candi;

  const ItemCard({super.key, required this.candi});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailScreen(candi: candi)),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        margin: const EdgeInsets.all(4),
        elevation: 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Hero(
                tag: candi.imageAsset,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    candi.imageAsset,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16, top: 8),
              child: Text(
                candi.name,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16, bottom: 8),
              child: Text(candi.type, style: const TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }
}
```

## Hasil akhir modul

Aplikasi **Wisata Candi** selesai 100%: katalog, pencarian, otentikasi terenkripsi, favorit persisten, profil, dan animasi Hero.

Checklist:

- [ ] Transisi foto candi dari **Home**, **Search**, maupun **Favorite** membesar mulus menuju header **DetailScreen** (dan menyusut kembali saat `←` ditekan).
- [ ] Seluruh 5 alur pengujian utama berjalan tanpa error di konsol.

Gambaran hasil:

```text
Home / Search / Favorite
       │
  [Hero img] ══(transisi mulus)══► DetailScreen
       ▲                                 │
       └────────── kembali (←) ──────────┘
```
