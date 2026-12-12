import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Layar pendaftaran akun lokal dengan validasi kata sandi dan enkripsi AES.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _nameError = '';
  String _usernameError = '';
  String _passwordError = '';
  bool _obscurePassword = true;

  bool _isPasswordValid(String password) {
    return password.length >= 8 &&
        password.contains(RegExp(r'[A-Z]')) &&
        password.contains(RegExp(r'[a-z]')) &&
        password.contains(RegExp(r'[0-9]')) &&
        password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
  }

  Future<void> _signUp() async {
    final name = _nameController.text.trim();
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    String nameErr = '';
    String usernameErr = '';
    String passwordErr = '';

    if (name.isEmpty) {
      nameErr = 'Nama tidak boleh kosong.';
    }
    if (username.isEmpty) {
      usernameErr = 'Nama pengguna tidak boleh kosong.';
    }
    if (password.isEmpty) {
      passwordErr = 'Kata sandi tidak boleh kosong.';
    } else if (!_isPasswordValid(password)) {
      passwordErr =
          'Minimal 8 karakter, kombinasi huruf besar, huruf kecil, angka, dan simbol.';
    }

    if (nameErr.isNotEmpty || usernameErr.isNotEmpty || passwordErr.isNotEmpty) {
      setState(() {
        _nameError = nameErr;
        _usernameError = usernameErr;
        _passwordError = passwordErr;
      });
      return;
    }

    setState(() {
      _nameError = '';
      _usernameError = '';
      _passwordError = '';
    });

    final prefs = await SharedPreferences.getInstance();
    final key = encrypt.Key.fromSecureRandom(32);
    final iv = encrypt.IV.fromSecureRandom(16);
    final encrypter = encrypt.Encrypter(encrypt.AES(key));

    await prefs.setString('fullname', encrypter.encrypt(name, iv: iv).base64);
    await prefs.setString(
      'username',
      encrypter.encrypt(username, iv: iv).base64,
    );
    await prefs.setString(
      'password',
      encrypter.encrypt(password, iv: iv).base64,
    );
    await prefs.setString('key', key.base64);
    await prefs.setString('iv', iv.base64);

    if (mounted) {
      Navigator.pushReplacementNamed(context, '/signin');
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
          padding: const EdgeInsets.all(16),
          child: Form(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Nama Lengkap',
                    errorText: _nameError.isNotEmpty ? _nameError : null,
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _usernameController,
                  decoration: InputDecoration(
                    labelText: 'Nama Pengguna',
                    errorText:
                        _usernameError.isNotEmpty ? _usernameError : null,
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'Kata Sandi',
                    errorText:
                        _passwordError.isNotEmpty ? _passwordError : null,
                    errorMaxLines: 2,
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      tooltip: _obscurePassword
                          ? 'Tampilkan kata sandi'
                          : 'Sembunyikan kata sandi',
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
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _signUp,
                    child: const Text('Sign Up'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
