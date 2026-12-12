import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:festival_nusantara_kel4/data/festival_data.dart';
import 'package:festival_nusantara_kel4/models/festival.dart';
import 'package:festival_nusantara_kel4/widgets/festival_card.dart';

/// Layar daftar festival favorit yang tersimpan persisten di SharedPreferences.
class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  bool _isSignedIn = false;
  List<Festival> _favoriteFestivals = [];

  @override
  void initState() {
    super.initState();
    _loadFavoriteFestivals();
  }

  Future<void> _loadFavoriteFestivals() async {
    final prefs = await SharedPreferences.getInstance();
    final signedIn = prefs.getBool('isSignedIn') ?? false;
    if (!signedIn) {
      if (!mounted) return;
      setState(() {
        _isSignedIn = false;
        _favoriteFestivals = [];
      });
      return;
    }

    final favorites = festivalList.where((festival) {
      return prefs.getBool('favorite_${festival.id}') ?? false;
    }).toList();

    if (!mounted) return;
    setState(() {
      _isSignedIn = true;
      _favoriteFestivals = favorites;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Festival Favorit')),
      body: !_isSignedIn
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.lock_outline,
                      size: 48,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Silakan Sign In untuk melihat festival favorit.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/signin')
                            .then((_) => _loadFavoriteFestivals());
                      },
                      child: const Text('Sign In'),
                    ),
                  ],
                ),
              ),
            )
          : _favoriteFestivals.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.favorite_border,
                          size: 48,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Belum ada festival yang ditambahkan ke favorit.',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.85,
                    crossAxisSpacing: 4,
                    mainAxisSpacing: 4,
                  ),
                  itemCount: _favoriteFestivals.length,
                  itemBuilder: (context, index) {
                    final festival = _favoriteFestivals[index];
                    return FestivalCard(
                      festival: festival,
                      onReturn: _loadFavoriteFestivals,
                    );
                  },
                ),
    );
  }
}
