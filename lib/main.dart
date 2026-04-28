import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'pages/login_page.dart';
import 'pages/dashboard.dart';

void main() async {
  // Wajib dipanggil karena kita melakukan operasi async (SharedPreferences) sebelum runApp
  WidgetsFlutterBinding.ensureInitialized();

  // Mengambil session dari Shared Preferences
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  runApp(SafeGuardApp(isLoggedIn: isLoggedIn));
}

class SafeGuardApp extends StatelessWidget {
  final bool isLoggedIn;

  const SafeGuardApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafeGuard - Personal Safety',
      debugShowCheckedModeBanner: false,

      // Tema Aplikasi (Warna merah identik dengan keamanan/safety)
      theme: ThemeData(
        primarySwatch: Colors.red,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),

      // Logika Penentuan Halaman Utama
      // Jika session ditemukan (true), langsung ke Dashboard. Jika tidak, ke Login.
      home: isLoggedIn ? DashboardPage() : LoginPage(),
    );
  }
}
