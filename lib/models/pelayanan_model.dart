class PelayananModel {
  final int id;
  final String nama;
  final String gambar;
  final String jamOperasional;
  final String dokter;
  final String fasilitas;
  final String deskripsi;
  final String maps;
  final String createdAt;

  PelayananModel({
    required this.id,
    required this.nama,
    required this.gambar,
    required this.jamOperasional,
    required this.dokter,
    required this.fasilitas,
    required this.deskripsi,
    required this.maps,
    required this.createdAt,
  });

  factory PelayananModel.fromJson(Map<String, dynamic> json) {
    return PelayananModel(
      id: int.parse(json["id"].toString()),
      nama: json["nama"] ?? "",
      gambar: json["gambar"] ?? "",
      jamOperasional: json["jam_operasional"] ?? "",
      dokter: json["dokter"] ?? "",
      fasilitas: json["fasilitas"] ?? "",
      deskripsi: json["deskripsi"] ?? "",
      maps: json["maps"] ?? "",
      createdAt: json["created_at"] ?? "",
    );
  }
}
