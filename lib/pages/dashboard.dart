import 'package:flutter/material.dart';
import 'homepage.dart';
import 'conversion.dart';
import 'game.dart';
import 'profile_page.dart';

class DashboardPage extends StatefulWidget {
  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // Indeks aktif untuk Bottom Navigation
  int _currentIndex = 0;

  // List halaman yang akan ditampilkan di Bottom Navigation
  final List<Widget> _pages = [
    HomePage(), // Menu Utama (SOS & LBS)
    ConversionPage(), // Menu Tambahan Konversi
    GamePage(), // Menu Fitur Mini Games
    ProfilePage(), // Menu Profil, Saran, & Logout
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack menjaga "state" halaman agar tidak ter-reset saat pindah tab
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        // Kriteria: Menu Bottom Navigation harus jelas
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.redAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.security), label: 'Safety'),
          BottomNavigationBarItem(
            icon: Icon(Icons.currency_exchange),
            label: 'Convert',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.videogame_asset),
            label: 'Games',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
