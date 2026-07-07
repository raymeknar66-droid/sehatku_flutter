import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:sehatku/models/pelayanan_model.dart';

class PelayananService {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  Future<List<PelayananModel>> getPelayanan() async {
    final response = await http.get(
      Uri.parse("$baseUrl/get_pelayanan.php"),
    );

    final json = jsonDecode(response.body);

    if (json["success"] == true) {
      List data = json["data"];

      return data.map((e) => PelayananModel.fromJson(e)).toList();
    }

    return [];
  }
}
