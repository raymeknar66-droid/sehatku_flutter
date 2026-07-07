import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:sehatku/models/tips_model.dart';

class TipsService {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  Future<List<TipsModel>> getTips() async {
    final response = await http.get(
      Uri.parse("$baseUrl/get_tips.php"),
    );

    final json = jsonDecode(response.body);

    if (json["success"] == true) {
      List data = json["data"];

      return data.map((e) => TipsModel.fromJson(e)).toList();
    }

    return [];
  }
}
