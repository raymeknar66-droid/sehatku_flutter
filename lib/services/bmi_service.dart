import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:sehatku/models/bmi_model.dart';

class BmiService {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  Future<Map<String, dynamic>> simpanBMI({
    required String nama,
    required String berat,
    required String tinggi,
    required String bmi,
    required String kategori,
    required String saran,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/simpan_bmi.php"),
      body: {
        "nama": nama,
        "berat": berat,
        "tinggi": tinggi,
        "bmi": bmi,
        "kategori": kategori,
        "saran": saran,
      },
    );

    return jsonDecode(response.body);
  }

  Future<List<BmiModel>> getRiwayatBMI() async {
    final response = await http.get(
      Uri.parse("$baseUrl/get_bmi.php"),
    );

    final json = jsonDecode(response.body);

    if (json["success"] == true) {
      List data = json["data"];

      return data
          .map(
            (e) => BmiModel.fromJson(e),
          )
          .toList();
    }

    return [];
  }
}
