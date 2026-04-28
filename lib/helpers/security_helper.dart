import 'dart:convert';
import 'package:crypto/crypto.dart';

class SecurityHelper {
  // Fungsi untuk enkripsi password sebelum disimpan/dicek ke DB
  static String hashPassword(String password) {
    var bytes = utf8.encode(password);
    var digest = sha256.convert(bytes);
    return digest.toString();
  }
}
