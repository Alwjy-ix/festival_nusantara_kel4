# Konteks Tugas PAB1 — Ringkasan Repo "modul-belajar-wisata-candi"

Repo ini adalah situs belajar (React + Vite) untuk mata kuliah Pemrograman Aplikasi Bergerak (Flutter). Seluruh materi Flutter-nya ada di tiga file data JavaScript; sisanya adalah kode situs web yang tidak berisi materi.

## Peta isi repo

| Bagian | Isi | Ada di file Markdown ini? |
| --- | --- | --- |
| `src/data/modulesData.js` | 10 modul praktikum step-by-step membangun app Wisata Candi | Ya → `01-praktikum-wisata-candi.md` |
| `src/data/courseMaterialsData.js` | 13 materi teori Flutter | Ya → `02-teori-pab.md` |
| `src/data/candiPreviewData.js` | Data 10 candi untuk preview situs | Ya → tabel di bawah |
| `src/App.jsx`, `src/components/*`, `src/index.css` | Kode tampilan situs web (React, CSS), bukan materi Flutter | Tidak, hanya dijelaskan di sini |
| `public/images/*` | Foto candi (jpg) dan ikon situs | Tidak (gambar) |
| `package.json`, `vite.config.js`, `vercel.json`, `index.html` | Konfigurasi build dan deploy situs | Tidak |

## Hubungan antar materi

- Praktikum Modul 1–10 membangun satu aplikasi Flutter utuh secara bertahap. Penyimpanan data (akun dan favorit) memakai **SharedPreferences**, bukan Provider.
- Materi Teori 6 (State Management) membahas **Provider** (`ChangeNotifier`, `MultiProvider`, `context.watch`/`read`). Itu hanya teori; tidak ada modul praktikum yang mengerjakannya.

## Data candi (dari `candiPreviewData.js`)

| Nama | Lokasi | Dibangun | Jenis | Aset gambar |
| --- | --- | --- | --- | --- |
| Candi Borobudur | Magelang, Jawa Tengah | Abad ke-9 | Candi Buddha | `/images/borobudur.jpg` |
| Candi Mendut | Magelang, Jawa Tengah | Abad ke-9 | Candi Buddha | `/images/mendut.jpg` |
| Candi Prambanan | Daerah Istimewa Yogyakarta | Abad ke-9 | Candi Hindu | `/images/prambanan.jpg` |
| Candi Lumbung | Klaten, Jawa Tengah | Abad ke-9 | Candi Buddha | `/images/lumbung.jpg` |
| Candi Sewu | Klaten, Jawa Tengah | Abad ke-8 | Candi Buddha | `/images/sewu.jpg` |
| Candi Kalasan | Daerah Istimewa Yogyakarta | Abad ke-8 | Candi Buddha | `/images/kalasan.jpg` |
| Candi Sari | Daerah Istimewa Yogyakarta | Abad ke-8 | Candi Buddha | `/images/sari.jpg` |
| Candi Plaosan | Klaten, Jawa Tengah | Abad ke-9 | Candi Buddha | `/images/plaosan.jpg` |
| Candi Singosari | Malang, Jawa Timur | Abad ke-13 | Candi Hindu-Buddha | `/images/singosari.jpg` |
| Candi Jago | Malang, Jawa Timur | Abad ke-13 | Candi Hindu-Buddha | `/images/jago.jpg` |

Deskripsi per candi:

- **Candi Borobudur**: Candi Borobudur, candi Buddha terbesar di dunia, dibangun oleh penganut Buddha Mahayana pada abad ke-9 di Jawa Tengah. Monumen ini terdiri atas sembilan teras berundak dengan ratusan arca Buddha dan stupa utama di puncak.
- **Candi Mendut**: Candi Mendut berada sekitar 3 km dari Borobudur dan menjadi satu kesatuan triwikrama candi Buddha bersama Pawon dan Borobudur.
- **Candi Prambanan**: Candi Prambanan merupakan kompleks candi Hindu terbesar di Indonesia yang dibangun untuk memuliakan Trimurti: Siwa, Wisnu, dan Brahma.
- **Candi Lumbung**: Candi Lumbung terletak di dalam kawasan Taman Wisata Candi Prambanan dan terdiri atas satu candi induk yang dikelilingi 16 candi perwara.
- **Candi Sewu**: Candi Sewu merupakan kompleks candi Buddha terbesar kedua di Indonesia setelah Borobudur, dijaga oleh sepasang arca Dwarapala di setiap gerbang.
- **Candi Kalasan**: Candi Kalasan adalah salah satu candi Buddha tertua di Yogyakarta yang dihiasi relief sulur dan lapisan bajralepa pada dindingnya.
- **Candi Sari**: Candi Sari dulunya berfungsi sebagai wihara bertingkat dua tempat tinggal dan belajar para biksu Buddha pada masa Dinasti Syailendra.
- **Candi Plaosan**: Candi Plaosan dikenal sebagai candi kembar yang memadukan unsur arsitektur Buddha dan Hindu pada era Mataram Kuno.
- **Candi Singosari**: Candi Singosari adalah peninggalan Kerajaan Singasari sebagai pendharmaan Raja Kertanegara di Kabupaten Malang.
- **Candi Jago**: Candi Jago memiliki arsitektur punden berundak dengan relief kisah Kunjarakarna, Parthayajna, dan Arjunawiwaha.
