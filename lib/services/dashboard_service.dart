import 'dart:convert';

import 'package:http/http.dart' as http;

class DashboardService {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  Future<Map<String, dynamic>> getDashboard() async {
    final response = await http.get(
      Uri.parse(
        "$baseUrl/dashboard.php",
      ),
    );

    return jsonDecode(
      response.body,
    );
  }
}
