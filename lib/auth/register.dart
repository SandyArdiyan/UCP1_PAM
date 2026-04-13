import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  final VoidCallback showLoginPage;

  const RegisterPage({
    super.key,
    required this.showLoginPage,
  });

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _usernameController = TextEditingController(); // Diasumsikan sebagai Email
  final _nimController = TextEditingController();
  final _confirmNimController = TextEditingController();

  bool isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _nimController.dispose();
    _confirmNimController.dispose();
    super.dispose();
  }

  Future signUp() async {
    // 1. Validasi NIM apakah sama
    if (!nimConfirmed()) {
      showError("Konfirmasi NIM tidak cocok!");
      return;
    }

    // 2. Validasi panjang NIM (Password Firebase min 6 karakter)
    if (_nimController.text.trim().length < 6) {
      showError("NIM (sebagai password) harus minimal 6 karakter");
      return;
    }

    try {
      setState(() {
        isLoading = true;
      });

      // CATATAN: Firebase mewajibkan format Email. 
      // Jika input user hanya 'budi', kita tambahkan domain palsu agar valid.
      String email = _usernameController.text.trim();
      if (!email.contains('@')) {
        email = "$email@example.com"; 
      }

      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: _nimController.text.trim(),
      );

      // Cek apakah widget masih aktif sebelum menampilkan UI
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Registrasi berhasil!"),
          backgroundColor: Colors.green,
        ),
      );

      // Kembali ke halaman login
      widget.showLoginPage();

    } on FirebaseAuthException catch (e) {
      String errorMessage = "Terjadi kesalahan";
      
      if (e.code == 'weak-password') {
        errorMessage = "NIM terlalu pendek (minimal 6 karakter).";
      } else if (e.code == 'email-already-in-use') {
        errorMessage = "Username ini sudah terdaftar.";
      } else if (e.code == 'invalid-email') {
        errorMessage = "Format username/email tidak valid.";
      }

      showError(errorMessage);

    } catch (e) {
      showError(e.toString());
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  bool nimConfirmed() {
    return _nimController.text.trim() == _confirmNimController.text.trim();
  }

  void showError(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Error"),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            )
          ],
        );
      },
    );
  }

  // Refactor: Menggunakan TextFormField agar lebih modern (opsional)
  Widget buildTextField(
      TextEditingController controller, String hint,
      {bool obscure = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[200],
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: TextField(
            controller: controller,
            obscureText: obscure,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: hint,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.person_add_alt_1, size: 100, color: Colors.deepPurple),
                const SizedBox(height: 50),
                const Text(
                  'Create Account',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Register with your Username & NIM',
                  style: TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 40),

                buildTextField(_usernameController, "Username / Email"),
                const SizedBox(height: 10),
                buildTextField(_nimController, "NIM", obscure: true),
                const SizedBox(height: 10),