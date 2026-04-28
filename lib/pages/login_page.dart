import 'package:flutter/material.dart';
import 'dashboard.dart';
import 'register_page.dart';
import '../data/database_helper.dart';
import '../data/shared_prefs.dart';
import '../services/auth_service.dart';
import '../helpers/security_helper.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();
  final DatabaseHelper _dbHelper = DatabaseHelper();

  void _handleLogin() async {
    String user = _usernameController.text;
    String pass = _passwordController.text;
    String hashedPass = SecurityHelper.hashPassword(pass);

    var loggedInUser = await _dbHelper.loginUser(user, hashedPass);

    if (loggedInUser != null) {
      await SharedPrefs.saveSession(
        userId: loggedInUser.id!,
        username: loggedInUser.username,
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => DashboardPage()),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login Gagal!")));
    }
  }

  void _handleBiometric() async {
    bool authenticated = await _authService.authenticateWithBiometrics();
    if (authenticated) {
      // Biometric biasanya digunakan jika user sudah pernah login sebelumnya
      // Untuk projek ini, kita asumsikan jika biometrik ok, langsung ke dashboard
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => DashboardPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.security, size: 100, color: Colors.red),
            Text(
              "SafeGuard Login",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: _handleLogin, child: Text("Login")),
                IconButton(
                  icon: Icon(Icons.fingerprint, size: 40),
                  onPressed: _handleBiometric,
                ),
              ],
            ),
            TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => RegisterPage()),
              ),
              child: Text("Belum punya akun? Daftar di sini"),
            ),
          ],
        ),
      ),
    );
  }
}
