class UserModel {
  final int id;
  final String namaLengkap;
  final String username;
  final String email;

  UserModel({
    required this.id,
    required this.namaLengkap,
    required this.username,
    required this.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: int.parse(json["id"].toString()),
      namaLengkap: json["nama_lengkap"] ?? "",
      username: json["username"] ?? "",
      email: json["email"] ?? "",
    );
  }
}
