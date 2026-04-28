import 'dart:convert';
import 'package:crypto/crypto.dart'; // Untuk hashing password
import 'package:local_auth/local_auth.dart'; // Untuk login biometric

class AuthService {
  // Instance untuk Biometric
  final LocalAuthentication _auth = LocalAuthentication();

  // --- 1. KEAMANAN: HASHING PASSWORD ---
  // Sesuai kriteria: login dengan enkripsi (tidak simpan plain text)
  static String hashPassword(String password) {
    var bytes = utf8.encode(password); // Ubah string ke bytes
    var digest = sha256.convert(bytes); // Proses menggunakan SHA-256
    return digest.toString(); // Kembalikan dalam bentuk string hex
  }

  // --- 2. LOGIN BIOMETRIC ---
  // Fungsi untuk mengecek apakah perangkat mendukung biometrik
  Future<bool> isBiometricAvailable() async {
    final bool canAuthenticateWithBiometrics = await _auth.canCheckBiometrics;
    final bool canAuthenticate =
        canAuthenticateWithBiometrics || await _auth.isDeviceSupported();
    return canAuthenticate;
  }

  // Fungsi untuk menjalankan autentikasi biometrik
  Future<bool> authenticateWithBiometrics() async {
    try {
      // 1. Cek apakah hardware tersedia
      bool canCheck = await _auth.canCheckBiometrics;
      bool isSupported = await _auth.isDeviceSupported();

      if (!canCheck && !isSupported) return false;

      // 2. Proses Autentikasi
      // Pada versi 2.3.0, kita gunakan parameter dasar saja
      return await _auth.authenticate(
        localizedReason: 'Scan sidik jari untuk masuk ke SafeGuard',
      );
    } catch (e) {
      print("Error Biometric: $e");
      return false;
    }
  }
}
