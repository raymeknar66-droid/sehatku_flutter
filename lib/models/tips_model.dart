class TipsModel {
  final int id;
  final String judul;
  final String isi;
  final String gambar;
  final String icon;
  final String createdAt;

  TipsModel({
    required this.id,
    required this.judul,
    required this.isi,
    required this.gambar,
    required this.icon,
    required this.createdAt,
  });

  factory TipsModel.fromJson(Map<String, dynamic> json) {
    return TipsModel(
      id: int.parse(json["id"].toString()),
      judul: json["judul"] ?? "",
      isi: json["isi"] ?? "",
      gambar: json["gambar"] ?? "",
      icon: json["icon"] ?? "",
      createdAt: json["created_at"] ?? "",
    );
  }
}
