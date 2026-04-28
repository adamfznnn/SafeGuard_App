import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  // Key untuk penyimpanan
  static const String _isLoggedInKey = 'isLoggedIn';
  static const String _usernameKey = 'username';
  static const String _userIdKey = 'userId';

  // Fungsi untuk menyimpan session saat login berhasil
  static Future<void> saveSession({
    required int userId,
    required String username,
  }) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, true);
    await prefs.setInt(_userIdKey, userId);
    await prefs.setString(_usernameKey, username);
  }

  // Fungsi untuk mengecek apakah user sedang login
  static Future<bool> isLoggedIn() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  // Fungsi untuk mengambil data username untuk halaman profil
  static Future<String?> getUsername() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_usernameKey);
  }

  // Fungsi untuk menghapus session saat LOGOUT
  static Future<void> removeSession() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_isLoggedInKey);
    await prefs.remove(_usernameKey);
    await prefs.remove(_userIdKey);
    // Jika ingin menghapus semua data sekaligus:
    // await prefs.clear();
  }
}
