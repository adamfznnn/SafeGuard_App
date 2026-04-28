import 'package:flutter/material.dart';
import '../data/database_helper.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart'; // Asumsi tempat SecurityHelper.hashPassword

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final DatabaseHelper _dbHelper = DatabaseHelper();

  void _handleRegister() async {
    String user = _usernameController.text;
    String pass = _passwordController.text;

    if (user.isNotEmpty && pass.isNotEmpty) {
      // Hashing password sebelum simpan
      String hashedPassword = SecurityHelper.hashPassword(pass);

      UserModel newUser = UserModel(
        username: user,
        password: hashedPassword,
        photoPath: "", // Default kosong
      );

      await _dbHelper.registerUser(newUser);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Registrasi Berhasil! Silakan Login.")),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Daftar SafeGuard")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _usernameController,
              decoration: InputDecoration(labelText: "Username"),
            ),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _handleRegister,
              child: Text("Daftar Sekarang"),
            ),
          ],
        ),
      ),
    );
  }
}
