import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:sehatku/models/berita_model.dart';

class BeritaService {
  static const String baseUrl = "http://10.0.2.2/sehatku_api/get_berita.php";

  Future<List<BeritaModel>> getBerita() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);

        if (json["success"] == true) {
          List list = json["data"];

          return list
              .map(
                (e) => BeritaModel.fromJson(e),
              )
              .toList();
        }
      }

      return [];
    } catch (e) {
      return [];
    }
  }
}
