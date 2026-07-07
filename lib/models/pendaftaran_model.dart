class PendaftaranModel {
  final int id;
  final String nama;
  final String nik;
  final String tanggalLahir;
  final String jenisKelamin;
  final String telepon;
  final String alamat;
  final String rumahSakit;
  final String poli;
  final String tanggalKunjungan;
  final String keluhan;
  final String status;
  final String createdAt;

  PendaftaranModel({
    required this.id,
    required this.nama,
    required this.nik,
    required this.tanggalLahir,
    required this.jenisKelamin,
    required this.telepon,
    required this.alamat,
    required this.rumahSakit,
    required this.poli,
    required this.tanggalKunjungan,
    required this.keluhan,
    required this.status,
    required this.createdAt,
  });

  factory PendaftaranModel.fromJson(Map<String, dynamic> json) {
    return PendaftaranModel(
      id: int.parse(json["id"].toString()),
      nama: json["nama"] ?? "",
      nik: json["nik"] ?? "",
      tanggalLahir: json["tanggal_lahir"] ?? "",
      jenisKelamin: json["jenis_kelamin"] ?? "",
      telepon: json["telepon"] ?? "",
      alamat: json["alamat"] ?? "",
      rumahSakit: json["rumah_sakit"] ?? "",
      poli: json["poli"] ?? "",
      tanggalKunjungan: json["tanggal_kunjungan"] ?? "",
      keluhan: json["keluhan"] ?? "",
      status: json["status"] ?? "",
      createdAt: json["created_at"] ?? "",
    );
  }
}
