class BmiModel {
  final int id;
  final String nama;
  final double berat;
  final double tinggi;
  final double bmi;
  final String kategori;
  final String saran;
  final String createdAt;

  BmiModel({
    required this.id,
    required this.nama,
    required this.berat,
    required this.tinggi,
    required this.bmi,
    required this.kategori,
    required this.saran,
    required this.createdAt,
  });

  factory BmiModel.fromJson(Map<String, dynamic> json) {
    return BmiModel(
      id: int.parse(json["id"].toString()),
      nama: json["nama"] ?? "",
      berat: double.parse(json["berat"].toString()),
      tinggi: double.parse(json["tinggi"].toString()),
      bmi: double.parse(json["bmi"].toString()),
      kategori: json["kategori"] ?? "",
      saran: json["saran"] ?? "",
      createdAt: json["created_at"] ?? "",
    );
  }
}
