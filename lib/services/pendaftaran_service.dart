import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:sehatku/models/pendaftaran_model.dart';

class PendaftaranService {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  Future<Map<String, dynamic>> simpanPendaftaran({
    required String nama,
    required String nik,
    required String tanggalLahir,
    required String jenisKelamin,
    required String telepon,
    required String alamat,
    required String rumahSakit,
    required String poli,
    required String tanggalKunjungan,
    required String keluhan,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/daftar.php"),
      body: {
        "nama": nama,
        "nik": nik,
        "tanggal_lahir": tanggalLahir,
        "jenis_kelamin": jenisKelamin,
        "telepon": telepon,
        "alamat": alamat,
        "rumah_sakit": rumahSakit,
        "poli": poli,
        "tanggal_kunjungan": tanggalKunjungan,
        "keluhan": keluhan,
      },
    );

    return jsonDecode(response.body);
  }

  Future<List<PendaftaranModel>> getRiwayat() async {
    final response = await http.get(
      Uri.parse("$baseUrl/get_pendaftaran.php"),
    );

    final json = jsonDecode(response.body);

    if (json["success"] == true) {
      List data = json["data"];

      return data
          .map(
            (e) => PendaftaranModel.fromJson(e),
          )
          .toList();
    }

    return [];
  }
}
