class ProfileModel {
  final int id;
  final String namaLengkap;
  final String username;
  final String email;
  final String noHp;
  final String tanggalLahir;
  final String jenisKelamin;
  final String alamat;
  final String foto;

  ProfileModel({
    required this.id,
    required this.namaLengkap,
    required this.username,
    required this.email,
    required this.noHp,
    required this.tanggalLahir,
    required this.jenisKelamin,
    required this.alamat,
    required this.foto,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: int.parse(json["id"].toString()),
      namaLengkap: json["nama_lengkap"] ?? "",
      username: json["username"] ?? "",
      email: json["email"] ?? "",
      noHp: json["no_hp"] ?? "",
      tanggalLahir: json["tanggal_lahir"] ?? "",
      jenisKelamin: json["jenis_kelamin"] ?? "",
      alamat: json["alamat"] ?? "",
      foto: json["foto"] ?? "",
    );
  }
}
