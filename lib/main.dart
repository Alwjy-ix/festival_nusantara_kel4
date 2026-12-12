import 'package:flutter/material.dart';
import 'package:festival_nusantara_kel4/screens/favorite_screen.dart';
import 'package:festival_nusantara_kel4/screens/home_screen.dart';
import 'package:festival_nusantara_kel4/screens/profile_screen.dart';
import 'package:festival_nusantara_kel4/screens/search_screen.dart';
import 'package:festival_nusantara_kel4/screens/sign_in_screen.dart';
import 'package:festival_nusantara_kel4/screens/sign_up_screen.dart';

void main() => runApp(const FestivalNusantaraApp());

/// Aplikasi utama Festival Nusantara dengan tema Terakota-Krem-Emas dan 4 tab.
class FestivalNusantaraApp extends StatelessWidget {
  const FestivalNusantaraApp({super.key});

  static const Color _terracottaPrimary = Color(0xFFB33F2B);
  static const Color _goldAccent = Color(0xFFC8963E);
  static const Color _warmCreamSurface = Color(0xFFFAF3EB);
  static const Color _warmCardSurface = Color(0xFFFFFBF6);

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _terracottaPrimary,
    ).copyWith(
      primary: _terracottaPrimary,
      secondary: _goldAccent,
      surface: _warmCreamSurface,
      surfaceContainerLow: _warmCardSurface,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Festival Nusantara',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: _warmCreamSurface,
        appBarTheme: AppBarTheme(
          backgroundColor: _warmCreamSurface,
          foregroundColor: _terracottaPrimary,
          iconTheme: const IconThemeData(color: _terracottaPrimary),
          titleTextStyle: const TextStyle(
            color: _terracottaPrimary,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        cardTheme: const CardThemeData(
          color: _warmCardSurface,
        ),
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

/// Layar induk dengan BottomNavigationBar 4 tab (Home, Search, Favorite, Profile).
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  static const List<Widget> _children = [
    HomeScreen(),
    SearchScreen(),
    FavoriteScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: _children[_currentIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: const Color(0xFFF3E6D8),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'Favorite',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
          selectedItemColor: colorScheme.primary,
          unselectedItemColor: colorScheme.onSurfaceVariant,
          showUnselectedLabels: true,
        ),
      ),
    );
  }
}
