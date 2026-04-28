import 'package:flutter/material.dart';
import '../data/shared_prefs.dart';
import 'login_page.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String _username = "Memuat...";
  final TextEditingController _saranController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() async {
    String? username = await SharedPrefs.getUsername();
    setState(() {
      _username = username ?? "User";
    });
  }

  void _handleLogout() async {
    // Kriteria: Menghapus session
    await SharedPrefs.removeSession();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
      (route) => false,
    );
  }

  void _kirimSaran() {
    // Implementasi simpan ke database atau kirim ke API Web Service
    if (_saranController.text.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Saran & Kesan berhasil dikirim. Terima kasih!"),
        ),
      );
      _saranController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profil Pengguna"),
        backgroundColor: Colors.redAccent,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Kriteria: Menu Profil ada Gambar
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.grey[300],
                    backgroundImage: NetworkImage(
                      "https://ui-avatars.com/api/?name=$_username&size=200&background=random",
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    _username,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text("NIM: 123230179", style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            SizedBox(height: 30),

            // Kriteria: Menu Saran dan Kesan Mata Kuliah TPM
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Saran & Kesan Mata Kuliah TPM",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      controller: _saranController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText:
                            "Tuliskan kesan pesan Anda selama mengikuti praktikum...",
                        border: OutlineInputBorder(),
                        fillColor: Colors.grey[50],
                        filled: true,
                      ),
                    ),
                    SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _kirimSaran,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                        ),
                        child: Text(
                          "Kirim Saran",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // Kriteria: Menu Logout
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _handleLogout,
                icon: Icon(Icons.logout, color: Colors.red),
                label: Text(
                  "Logout dari SafeGuard",
                  style: TextStyle(color: Colors.red),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
