import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:google_generative_ai/google_generative_ai.dart';

class ApiService {
  // --- 1. INTEGRASI GEMINI AI (Kriteria LLM) ---
  // Dapatkan API Key dari https://aistudio.google.com/
  static const String _geminiApiKey = "AIzaSyDlVgvWckQ7JFKrqPEvcPQV9aAtYk9qMOY";

  Future<String> getSafetyAdvice(String userQuery) async {
    try {
      final model = GenerativeModel(
        model: 'gemini-1.5-flash',
        apiKey: _geminiApiKey,
      );
      final content = [
        Content.text(
          "Kamu adalah asisten SafeGuard. Berikan saran keamanan singkat dan taktis untuk situasi berikut: $userQuery",
        ),
      ];

      final response = await model.generateContent(content);
      return response.text ?? "Maaf, asisten sedang sibuk.";
    } catch (e) {
      return "Gagal terhubung ke AI. Pastikan internet aktif.";
    }
  }

  // --- 2. WEB SERVICE (Kriteria Web Service & Data Luar) ---
  // Kita gunakan MockAPI atau server sendiri untuk menyimpan Saran/Kesan
  final String _baseUrl =
      "https://662659350523321.mockapi.io/api/v1"; // Contoh URL MockAPI

  Future<bool> sendFeedback({
    required String username,
    required String feedback,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$_baseUrl/feedback"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": username,
          "content": feedback,
          "timestamp": DateTime.now().toIso8601String(),
        }),
      );

      return response.statusCode == 201; // Berhasil jika status 201 (Created)
    } catch (e) {
      print("Error Web Service: $e");
      return false;
    }
  }

  // --- 3. AMBIL DATA LUAR (Kriteria Data Luar) ---
  // Misal mengambil daftar nomor telepon darurat dari API publik
  Future<List<dynamic>> getEmergencyContacts() async {
    try {
      final response = await http.get(Uri.parse("$_baseUrl/contacts"));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return [];
    } catch (e) {
      return [];
    }
  }
}
