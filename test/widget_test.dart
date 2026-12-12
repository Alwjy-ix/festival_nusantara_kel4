import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:festival_nusantara_kel4/data/festival_data.dart';
import 'package:festival_nusantara_kel4/main.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('F1 & F2: HomeScreen menampilkan katalog dan membuka DetailScreen',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const FestivalNusantaraApp());
    await tester.pumpAndSettle();

    expect(festivalList.length, greaterThanOrEqualTo(10));
    expect(find.text('Festival Nusantara'), findsOneWidget);
    expect(find.text('Pasola'), findsOneWidget);

    await tester.tap(find.text('Pasola'));
    await tester.pumpAndSettle();

    expect(find.text('Deskripsi'), findsOneWidget);
    expect(find.text('Galeri'), findsOneWidget);
    expect(find.byTooltip('Kembali'), findsOneWidget);

    await tester.tap(find.byTooltip('Kembali'));
    await tester.pumpAndSettle();

    expect(find.text('Festival Nusantara'), findsOneWidget);
  });

  testWidgets(
      'F3 & F10: SearchScreen filter kata kunci, tombol clear, empty state, dan chip kategori',
      (WidgetTester tester) async {
    await tester.pumpWidget(const FestivalNusantaraApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Hapus pencarian'), findsNothing);

    await tester.enterText(find.byType(TextField), 'bali');
    await tester.pumpAndSettle();

    expect(find.byTooltip('Hapus pencarian'), findsOneWidget);
    expect(find.text('Pesta Kesenian Bali'), findsOneWidget);
    expect(find.text('Pasola'), findsNothing);

    await tester.tap(find.byTooltip('Hapus pencarian'));
    await tester.pumpAndSettle();

    expect(find.text('Pasola'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'xyznonexistent');
    await tester.pumpAndSettle();

    expect(find.text('Festival tidak ditemukan'), findsOneWidget);

    await tester.tap(find.byTooltip('Hapus pencarian'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ChoiceChip, 'Olahraga Tradisional'));
    await tester.pumpAndSettle();

    expect(find.text('Pasola'), findsOneWidget);
    expect(find.text('Karapan Sapi'), findsOneWidget);
    expect(find.text('Pesta Kesenian Bali'), findsNothing);
  });

  testWidgets(
      'F5, F6, F7, F8: Alur penuh Sign Up AES, Sign In, Favorit, Edit Nama, dan Sign Out',
      (WidgetTester tester) async {
    await tester.pumpWidget(const FestivalNusantaraApp());
    await tester.pumpAndSettle();

    // Favorit saat belum login mengarahkan ke Sign In
    await tester.tap(find.text('Pasola'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Favorit'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'Sign In'), findsOneWidget);

    // Login sebelum daftar ditolak
    await tester.enterText(find.byType(TextFormField).at(0), 'dzikri24');
    await tester.enterText(find.byType(TextFormField).at(1), 'Nusantara@2026');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle();

    expect(
      find.text('Pengguna belum terdaftar. Silakan daftar terlebih dahulu.'),
      findsOneWidget,
    );

    // Buka Sign Up via tautan daftar
    await tester.tap(find.text('Daftar di sini.'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppBar, 'Sign Up'), findsOneWidget);

    // Password lemah ditolak
    await tester.enterText(find.byType(TextFormField).at(0), 'Dzikri');
    await tester.enterText(find.byType(TextFormField).at(1), 'dzikri24');
    await tester.enterText(find.byType(TextFormField).at(2), 'lemah');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign Up'));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Minimal 8 karakter'),
      findsOneWidget,
    );

    // Sign Up valid -> diarahkan ke Sign In
    await tester.enterText(find.byType(TextFormField).at(2), 'Nusantara@2026');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign Up'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'Sign In'), findsOneWidget);

    // Sign In dengan password salah
    await tester.enterText(find.byType(TextFormField).at(0), 'dzikri24');
    await tester.enterText(find.byType(TextFormField).at(1), 'Salah@123');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Nama pengguna atau kata sandi salah.'), findsOneWidget);

    // Sign In valid -> kembali ke MainScreen
    await tester.enterText(find.byType(TextFormField).at(1), 'Nusantara@2026');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Festival Nusantara'), findsOneWidget);

    // Tambahkan Pasola ke favorit
    await tester.tap(find.text('Pasola'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Favorit'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Kembali'));
    await tester.pumpAndSettle();

    // Cek tab Favorite
    await tester.tap(find.text('Favorite'));
    await tester.pumpAndSettle();
    expect(find.text('Pasola'), findsOneWidget);

    // Cek tab Profile
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text(': dzikri24'), findsOneWidget);
    expect(find.text(': Dzikri'), findsOneWidget);
    expect(find.text(': 1'), findsOneWidget);

    // Ubah nama lengkap
    await tester.tap(find.byTooltip('Ubah Nama'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(TextField),
      ),
      'Dzikri Alamsyah',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Simpan'));
    await tester.pumpAndSettle();
    expect(find.text(': Dzikri Alamsyah'), findsOneWidget);

    // Batalkan favorit dari tab Favorite -> Detail -> kembali -> Favorite kosong
    await tester.tap(find.text('Favorite'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pasola'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Favorit'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Kembali'));
    await tester.pumpAndSettle();
    expect(
      find.text('Belum ada festival yang ditambahkan ke favorit.'),
      findsOneWidget,
    );

    // Sign Out
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(OutlinedButton, 'Sign Out'));
    await tester.pumpAndSettle();
    expect(find.text(': Dzikri Alamsyah'), findsNothing);

    await tester.tap(find.text('Favorite'));
    await tester.pumpAndSettle();
    expect(
      find.text('Silakan Sign In untuk melihat festival favorit.'),
      findsOneWidget,
    );
  });
}
