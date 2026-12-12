import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:festival_nusantara_kel4/data/festival_data.dart';
import 'package:festival_nusantara_kel4/widgets/profile_info_item.dart';

/// Layar profil pengguna: info akun terenkripsi, edit nama, dan Sign In/Out.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isSignedIn = false;
  String _fullName = '';
  String _userName = '';
  int _favoriteCount = 0;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final signedIn = prefs.getBool('isSignedIn') ?? false;
    if (!signedIn) {
      if (!mounted) return;
      setState(() {
        _isSignedIn = false;
        _fullName = '';
        _userName = '';
        _favoriteCount = 0;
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
      if (encFull.isNotEmpty) {
        decFull = encrypter.decrypt64(encFull, iv: iv);
      }
      decUser = encrypter.decrypt64(encUser, iv: iv);
    }

    int favCount = 0;
    for (final festival in festivalList) {
      if (prefs.getBool('favorite_${festival.id}') ?? false) {
        favCount++;
      }
    }

    if (!mounted) return;
    setState(() {
      _isSignedIn = true;
      _fullName = decFull;
      _userName = decUser;
      _favoriteCount = favCount;
    });
  }

  Future<void> _signIn() async {
    await Navigator.pushNamed(context, '/signin');
    await _loadUserData();
  }

  Future<void> _signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isSignedIn', false);
    if (!mounted) return;
    setState(() {
      _isSignedIn = false;
      _fullName = '';
      _userName = '';
      _favoriteCount = 0;
    });
  }

  Future<void> _editFullName() async {
    final newName = await showDialog<String>(
      context: context,
      builder: (context) => _EditNameDialog(initialName: _fullName),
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
      await prefs.setString(
        'fullname',
        encrypter.encrypt(newName, iv: iv).base64,
      );
      if (!mounted) return;
      setState(() => _fullName = newName);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              height: 180,
              width: double.infinity,
              color: colorScheme.primary,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 130),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: colorScheme.surface,
                            width: 3,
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
                    ),
                  ),
                  const SizedBox(height: 20),
                  Divider(color: colorScheme.outlineVariant),
                  const SizedBox(height: 4),
                  ProfileInfoItem(
                    icon: Icons.person_outline,
                    label: 'Pengguna',
                    value: _userName,
                    iconColor: colorScheme.secondary,
                  ),
                  const SizedBox(height: 4),
                  Divider(color: colorScheme.outlineVariant),
                  const SizedBox(height: 4),
                  ProfileInfoItem(
                    icon: Icons.badge_outlined,
                    label: 'Nama',
                    value: _fullName,
                    showEditIcon: _isSignedIn,
                    onEditPressed: _editFullName,
                    iconColor: colorScheme.primary,
                  ),
                  const SizedBox(height: 4),
                  Divider(color: colorScheme.outlineVariant),
                  const SizedBox(height: 4),
                  ProfileInfoItem(
                    icon: Icons.favorite,
                    label: 'Favorit',
                    value: _isSignedIn ? '$_favoriteCount' : '',
                    iconColor: Colors.red,
                  ),
                  const SizedBox(height: 4),
                  Divider(color: colorScheme.outlineVariant),
                  const SizedBox(height: 24),
                  _isSignedIn
                      ? OutlinedButton.icon(
                          onPressed: _signOut,
                          icon: const Icon(Icons.logout),
                          label: const Text('Sign Out'),
                        )
                      : FilledButton.icon(
                          onPressed: _signIn,
                          icon: const Icon(Icons.login),
                          label: const Text('Sign In'),
                        ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EditNameDialog extends StatefulWidget {
  final String initialName;

  const _EditNameDialog({required this.initialName});

  @override
  State<_EditNameDialog> createState() => _EditNameDialogState();
}

class _EditNameDialogState extends State<_EditNameDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ubah Nama Lengkap'),
      content: TextField(
        controller: _controller,
        decoration: const InputDecoration(
          labelText: 'Nama Lengkap',
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _controller.text.trim()),
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
