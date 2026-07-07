import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  // Android Emulator
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  // Kalau HP asli nanti tinggal ganti ke IP laptop
  // static const String baseUrl = "http://192.168.1.10/sehatku_api";

  Future<Map<String, dynamic>> login(
    String username,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/login.php"),
      body: {
        "username": username,
        "password": password,
      },
    );

    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> register(
    String nama,
    String username,
    String email,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/register.php"),
      body: {
        "nama_lengkap": nama,
        "username": username,
        "email": email,
        "password": password,
      },
    );

    return jsonDecode(response.body);
  }
}
