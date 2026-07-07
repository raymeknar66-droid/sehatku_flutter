import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:sehatku/models/profile_model.dart';

class ProfileService {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  Future<ProfileModel?> getProfile(String username) async {
    final response = await http.get(
      Uri.parse(
        "$baseUrl/get_profile.php?username=$username",
      ),
    );

    final json = jsonDecode(response.body);

    if (json["success"] == true) {
      return ProfileModel.fromJson(json["data"]);
    }

    return null;
  }

  Future<Map<String, dynamic>> updateProfile({
    required String id,
    required String nama,
    required String email,
    required String noHp,
    required String tanggalLahir,
    required String jenisKelamin,
    required String alamat,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/update_profile.php"),
      body: {
        "id": id,
        "nama_lengkap": nama,
        "email": email,
        "no_hp": noHp,
        "tanggal_lahir": tanggalLahir,
        "jenis_kelamin": jenisKelamin,
        "alamat": alamat,
      },
    );

    return jsonDecode(response.body);
  }
}
