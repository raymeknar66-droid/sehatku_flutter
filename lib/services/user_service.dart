import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:sehatku/models/user_model.dart';

class UserService {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  Future<List<UserModel>> getUser() async {
    final response = await http.get(
      Uri.parse("$baseUrl/admin_get_user.php"),
    );

    final json = jsonDecode(response.body);

    if (json["success"] == true) {
      List data = json["data"];

      return data.map((e) => UserModel.fromJson(e)).toList();
    }

    return [];
  }
}
