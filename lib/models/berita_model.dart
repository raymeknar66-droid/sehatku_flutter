class BeritaModel {
  final int id;
  final String judul;
  final String isi;
  final String gambar;
  final String createdAt;

  BeritaModel({
    required this.id,
    required this.judul,
    required this.isi,
    required this.gambar,
    required this.createdAt,
  });

  factory BeritaModel.fromJson(Map<String, dynamic> json) {
    return BeritaModel(
      id: int.parse(json['id'].toString()),
      judul: json['judul'] ?? '',
      isi: json['isi'] ?? '',
      gambar: json['gambar'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }
}
