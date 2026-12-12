import 'package:festival_nusantara_kel4/models/festival.dart';

/// Kategori festival yang tersedia untuk katalog dan penyaringan.
const List<String> festivalCategories = [
  'Semua',
  'Adat',
  'Seni',
  'Keagamaan',
  'Olahraga Tradisional',
];

/// Daftar katalog festival budaya Nusantara.
///
/// Periode pelaksanaan ditulis sebagai rentang umum karena sebagian besar
/// mengikuti kalender adat, Hijriah, atau Imlek yang bergeser setiap tahun.
/// Kredit foto mengacu pada metadata Wikimedia Commons masing-masing berkas.
final List<Festival> festivalList = [
  Festival(
    id: 'pasola',
    name: 'Pasola',
    location: 'Sumba Barat & Sumba Barat Daya, NTT',
    time: 'Februari–Maret (mengikuti kalender adat Marapu)',
    category: 'Olahraga Tradisional',
    description:
        'Pasola adalah tradisi ketangkasan berkuda masyarakat Sumba berupa '
        'permainan saling melempar lembing kayu tumpul antar dua kelompok '
        'penunggang kuda di lapangan terbuka. Ritual ini berkaitan erat dengan '
        'penyambutan musim tanam dan upacara adat Marapu setelah kemunculan '
        'cacing laut nyale di pesisir pantai.',
    imageAsset: 'images/pasola.jpg',
    imageUrls: [
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/8e/Pasola.jpg/960px-Pasola.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/7f/PasolaTerreinSoemba.JPG/960px-PasolaTerreinSoemba.JPG',
    ],
    imageCredit:
        'Foto utama: RaiyaniM (CC BY-SA 4.0); Galeri: Wybe (CC BY-SA 3.0) via Wikimedia Commons',
  ),
  Festival(
    id: 'tabuik',
    name: 'Festival Tabuik',
    location: 'Kota Pariaman, Sumatera Barat',
    time: '1–10 Muharam (kalender Hijriah, tahunan)',
    category: 'Keagamaan',
    description:
        'Tabuik (Hoyak Tabuik) adalah tradisi budaya dan peringatan keagamaan '
        'masyarakat pesisir Pariaman untuk memperingati Asyura pada bulan '
        'Muharam. Puncak acara ditandai dengan arak-arakan menara Tabuik '
        'setinggi belasan meter menuju Pantai Gandoriah sebelum dilarung ke laut.',
    imageAsset: 'images/tabuik.jpg',
    imageUrls: [
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/60/Tabuik_di_Pariaman%2C_Sumatra_Barat.jpg/960px-Tabuik_di_Pariaman%2C_Sumatra_Barat.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/9/99/Festival_Tabuik_di_Pariaman.jpg/960px-Festival_Tabuik_di_Pariaman.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/30/Pembuatan_Tabuik_di_Pariaman.jpg/960px-Pembuatan_Tabuik_di_Pariaman.jpg',
    ],
    imageCredit:
        'Foto utama: Pemerintah Kota Pariaman (Public Domain); Galeri: Syofiardi Bachyul Jb (CC BY-SA 4.0) via Wikimedia Commons',
  ),
  Festival(
    id: 'reog',
    name: 'Grebeg Suro & Reog Ponorogo',
    location: 'Ponorogo, Jawa Timur',
    time: 'Menjelang hingga awal Muharam / Suro (tahunan)',
    category: 'Seni',
    description:
        'Grebeg Suro merupakan perayaan tahunan masyarakat Ponorogo untuk '
        'menyambut Tahun Baru Islam sekaligus menjadi panggung Festival '
        'Nasional Reog Ponorogo. Pertunjukan menampilkan penari Dadak Merak, '
        'Jathil, Warok, dan Bujang Ganong yang memadukan seni tari, musik '
        'tradisional, dan kekuatan fisik.',
    imageAsset: 'images/reog.jpg',
    imageUrls: [
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/29/Reog_ponorogo_dalam_event_eksotika_bromo.jpg/960px-Reog_ponorogo_dalam_event_eksotika_bromo.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c8/Atraksi_Sembur_Api_Reog_Ponorogo.jpg/960px-Atraksi_Sembur_Api_Reog_Ponorogo.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/de/Warok_Ponorogo_bersama_kepala_Reog_macan_loreng_dan_Tutul.jpg/960px-Warok_Ponorogo_bersama_kepala_Reog_macan_loreng_dan_Tutul.jpg',
    ],
    imageCredit:
        'Foto utama: Ferry pepenk (CC BY-SA 4.0); Galeri: Dedesudiana265 (CC BY-SA 4.0), Vstwkr (CC BY 4.0) via Wikimedia Commons',
  ),
  Festival(
    id: 'sekaten',
    name: 'Sekaten & Grebeg Maulud',
    location: 'Yogyakarta & Surakarta',
    time: 'Bulan Rabiulawal / Mulud (kalender Hijriah, tahunan)',
    category: 'Keagamaan',
    description:
        'Sekaten adalah rangkaian tradisi Keraton Yogyakarta dan Keraton '
        'Surakarta untuk memperingati Maulid Nabi Muhammad SAW. Selama satu '
        'pekan gamelan pusaka Sekaten ditabuh di halaman Masjid Agung, lalu '
        'ditutup dengan prosesi Grebeg Maulud berupa arak-arakan gunungan hasil '
        'bumi.',
    imageAsset: 'images/sekaten.jpg',
    imageUrls: [
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/43/Grebeg_Maulud.jpg/960px-Grebeg_Maulud.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c2/Sekaten_Yogyakarta_2011_1.JPG/960px-Sekaten_Yogyakarta_2011_1.JPG',
      'https://upload.wikimedia.org/wikipedia/commons/a/a2/Grebeg_Maulud_of_Keraton_Surakarta.jpg',
    ],
    imageCredit:
        'Foto utama: Boimar admaja (CC BY-SA 4.0); Galeri: Midori & AdityaDarmasurya (CC BY 3.0) via Wikimedia Commons',
  ),
  Festival(
    id: 'pkb',
    name: 'Pesta Kesenian Bali',
    location: 'Denpasar, Bali',
    time: 'Juni–Juli (tahunan)',
    category: 'Seni',
    description:
        'Pesta Kesenian Bali (PKB) adalah festival seni dan budaya tahunan '
        'terbesar di Bali yang digelar di Taman Budaya Art Centre Denpasar. '
        'Acara dibuka dengan pawai budaya kabupaten/kota se-Bali dan diisi '
        'berbagai pementasan tari, tabuh gamelan, wayang, hingga pameran kriya.',
    imageAsset: 'images/pkb.jpg',
    imageUrls: [
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d4/Young_girls_in_Balinese_festival%3B_John_Y._Can%3B_September_2010.jpg/960px-Young_girls_in_Balinese_festival%3B_John_Y._Can%3B_September_2010.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/9/91/Cakepung-1.jpg/960px-Cakepung-1.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/2e/Cakepung-4.jpg/960px-Cakepung-4.jpg',
    ],
    imageCredit:
        'Foto utama: John Y. Can (CC BY 2.0); Galeri: Dinas Kebudayaan Kab. Karangasem (Public Domain) via Wikimedia Commons',
  ),
  Festival(
    id: 'baliem',
    name: 'Festival Lembah Baliem',
    location: 'Wamena, Papua Pegunungan',
    time: 'Agustus (tahunan)',
    category: 'Adat',
    description:
        'Festival Lembah Baliem mempertemukan suku Dani, Lani, dan Yali di '
        'Kabupaten Jayawijaya dalam pergelaran budaya tahunan. Pengunjung dapat '
        'menyaksikan simulasi perang adat yang bersifat rekreatif, tarian '
        'tradisional, musik pikon, karapan babi, hingga prosesi bakar batu.',
    imageAsset: 'images/baliem.jpg',
    imageUrls: [
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/36/Festival_Lembah_Baliem.jpg/960px-Festival_Lembah_Baliem.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/46/Festival_Lembah_Baliem_01.jpg/960px-Festival_Lembah_Baliem_01.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/cc/Opening_Ceremony_of_Baliem_Valley_Festival_2018.jpg/960px-Opening_Ceremony_of_Baliem_Valley_Festival_2018.jpg',
    ],
    imageCredit:
        'Foto utama: Gatot Sukarno Putra (CC BY-SA 4.0); Galeri: Trisno Utomo Cibodas & Nurul Ichlasiah (CC BY-SA 4.0) via Wikimedia Commons',
  ),
  Festival(
    id: 'erau',
    name: 'Festival Erau',
    location: 'Tenggarong, Kutai Kartanegara, Kalimantan Timur',
    time: 'Pertengahan hingga akhir tahun (tahunan)',
    category: 'Adat',
    description:
        'Erau berasal dari kata "eroh" dalam bahasa Kutai yang berarti ramai '
        'dan penuh sukacita. Awalnya merupakan upacara penobatan raja di '
        'Kesultanan Kutai Kartanegara Ing Martadipura, kini Erau menjadi pesta '
        'budaya rakyat dengan ritual adat seperti Beseprah, Mengulur Naga, dan '
        'Belimbur.',
    imageAsset: 'images/erau.jpg',
    imageUrls: [
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/32/Beseprah_Erau_150610.JPG/960px-Beseprah_Erau_150610.JPG',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/01/BESEPRAH.jpg/960px-BESEPRAH.jpg',
      'https://upload.wikimedia.org/wikipedia/commons/1/14/Erau_2012_%284%29.jpg',
    ],
    imageCredit:
        'Foto utama: Ezagren (CC BY-SA 4.0); Galeri: Heri Setiono (CC BY-SA 4.0), Ezagren (Attribution) via Wikimedia Commons',
  ),
  Festival(
    id: 'cap_go_meh',
    name: 'Cap Go Meh Singkawang',
    location: 'Singkawang, Kalimantan Barat',
    time: 'Hari ke-15 Tahun Baru Imlek (Januari–Februari)',
    category: 'Keagamaan',
    description:
        'Perayaan Cap Go Meh di Singkawang terkenal dengan pawai ratusan '
        'Tatung, yaitu sosok yang dipercaya dimasuki roh leluhur untuk '
        'menolak bala dan membersihkan kota dari energi negatif. Selain pawai '
        'Tatung, festival juga dimeriahkan barongsai, naga, dan lampion.',
    imageAsset: 'images/cap_go_meh.jpg',
    imageUrls: [
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a4/FESTIVAL_CAP_GO_MEH_2020_at_SINGKAWANG.jpg/960px-FESTIVAL_CAP_GO_MEH_2020_at_SINGKAWANG.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/23/Gerbang_Cap_Go_Meh_Singkawang.jpg/960px-Gerbang_Cap_Go_Meh_Singkawang.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/3d/Cap_go_meh_12-02-2025.jpg/960px-Cap_go_meh_12-02-2025.jpg',
    ],
    imageCredit:
        'Foto utama: Liuzhary (CC BY-SA 4.0); Galeri: Wadaihangit & Sui Strider (CC BY-SA 4.0) via Wikimedia Commons',
  ),
  Festival(
    id: 'bau_nyale',
    name: 'Festival Bau Nyale',
    location: 'Lombok Tengah, Nusa Tenggara Barat',
    time: 'Februari–Maret (tanggal 20 bulan ke-10 penanggalan Sasak)',
    category: 'Adat',
    description:
        'Bau Nyale adalah tradisi masyarakat Suku Sasak menangkap cacing laut '
        'berwarna-warni (nyale) menjelang fajar di pantai selatan Lombok, '
        'seperti Pantai Seger. Tradisi ini berakar pada legenda Putri '
        'Mandalika yang mengorbankan dirinya demi kedamaian dan kemakmuran '
        'rakyat Lombok.',
    imageAsset: 'images/bau_nyale.jpg',
    imageUrls: [
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/9/93/Event_Rakyat_Lombok%2C_Bau_Nyale.jpg/960px-Event_Rakyat_Lombok%2C_Bau_Nyale.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/6d/Bau_Nyale_festival.jpg/960px-Bau_Nyale_festival.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/29/Penikmat_even_putri_mandalika_dari_ketinggian.jpg/960px-Penikmat_even_putri_mandalika_dari_ketinggian.jpg',
    ],
    imageCredit:
        'Foto utama: San jmx (CC BY-SA 4.0); Galeri: Ken Miichi (CC BY 2.0), San jmx (CC BY-SA 4.0) via Wikimedia Commons',
  ),
  Festival(
    id: 'karapan_sapi',
    name: 'Karapan Sapi',
    location: 'Pulau Madura, Jawa Timur',
    time: 'Agustus–Oktober (babak penyisihan hingga Piala Presiden)',
    category: 'Olahraga Tradisional',
    description:
        'Karapan Sapi adalah perlombaan pacuan sepasang sapi yang menarik '
        'kereta kayu (kaleles) beserta jokinya di lintasan sekitar 100 meter. '
        'Tradisi turun-temurun masyarakat Madura ini diiringi musik saronen '
        'dan menjadi ajang kebanggaan serta silaturahmi antar daerah di Madura.',
    imageAsset: 'images/karapan_sapi.jpg',
    imageUrls: [
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e0/Karapan_Sapi_Madura.jpg/960px-Karapan_Sapi_Madura.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/0/02/Karapan_sapi_madura.jpg/960px-Karapan_sapi_madura.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d2/Madura_bull_racing_1999-cropped.jpeg/960px-Madura_bull_racing_1999-cropped.jpeg',
    ],
    imageCredit:
        'Foto utama: Ivuvisual (CC BY-SA 4.0); Galeri: LonNyoe (CC BY-SA 4.0), Bennylin (CC BY-SA 3.0) via Wikimedia Commons',
  ),
  Festival(
    id: 'dugderan',
    name: 'Dugderan',
    location: 'Kota Semarang, Jawa Tengah',
    time: 'Menjelang bulan Ramadan (1–2 minggu sebelum puasa)',
    category: 'Keagamaan',
    description:
        'Dugderan adalah festival rakyat khas Semarang untuk menyambut datangnya '
        'bulan suci Ramadan. Nama "Dugderan" berasal dari bunyi bedug ("dug") '
        'dan meriam/mercon ("der"). Acara dimeriahkan kirab budaya, pasar '
        'malam, serta ikon makhluk mitologis Warak Ngendog.',
    imageAsset: 'images/dugderan.jpg',
    imageUrls: [
      'https://upload.wikimedia.org/wikipedia/commons/3/3d/Dugderan.jpg',
      'https://upload.wikimedia.org/wikipedia/commons/6/6e/Dugderan_1.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b6/Warak_ngendog%2C_in_the_collection_of_the_Great_Mosque_of_Central_Java%2C_2014-06-19.jpg/960px-Warak_ngendog%2C_in_the_collection_of_the_Great_Mosque_of_Central_Java%2C_2014-06-19.jpg',
    ],
    imageCredit:
        'Foto utama: Kauman KKQ (CC BY-SA 4.0); Galeri: Kauman KKQ (CC BY-SA 4.0), Crisco 1492 (CC BY-SA 3.0) via Wikimedia Commons',
  ),
  Festival(
    id: 'bidar',
    name: 'Lomba Perahu Bidar',
    location: 'Sungai Musi, Palembang, Sumatera Selatan',
    time: 'Agustus (sekitar peringatan Hari Kemerdekaan RI)',
    category: 'Olahraga Tradisional',
    description:
        'Lomba Perahu Bidar merupakan perlombaan mendayung perahu kayu panjang '
        'berukuran hingga puluhan meter di Sungai Musi yang diawaki puluhan '
        'pendayung. Berakar dari tradisi patroli perairan Kerajaan Sriwijaya '
        'dan Kesultanan Palembang, acara ini menjadi pesta rakyat tahunan di '
        'tepian Jembatan Ampera.',
    imageAsset: 'images/bidar.jpg',
    imageUrls: [
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/5/51/Lomba_Bidar_Desa_Tanjung_Atap_Barat_2024.jpg/960px-Lomba_Bidar_Desa_Tanjung_Atap_Barat_2024.jpg',
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e5/Lomba_Perahu_Musi.jpg/960px-Lomba_Perahu_Musi.jpg',
    ],
    imageCredit:
        'Foto utama: Makkiahmad85 (CC BY-SA 4.0); Galeri: baka_neko_baka (CC BY 2.0) via Wikimedia Commons',
  ),
];
