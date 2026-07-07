import 'package:flutter/material.dart';
import 'package:sehatku/models/profile_model.dart';
import 'package:sehatku/services/profile_service.dart';

class ProfileScreen extends StatefulWidget {
  final String username;

  const ProfileScreen({
    super.key,
    required this.username,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final nama = TextEditingController();
  final email = TextEditingController();
  final noHp = TextEditingController();
  final alamat = TextEditingController();
  final tanggal = TextEditingController();

  String jenisKelamin = "Laki-laki";

  bool loading = true;

  int id = 0;

  Future loadProfile() async {
    ProfileModel? data = await ProfileService().getProfile(widget.username);

    if (data != null) {
      id = data.id;

      nama.text = data.namaLengkap;

      email.text = data.email;

      noHp.text = data.noHp;

      alamat.text = data.alamat;

      tanggal.text = data.tanggalLahir;

      if (data.jenisKelamin.isNotEmpty) {
        jenisKelamin = data.jenisKelamin;
      }
    }

    setState(() {
      loading = false;
    });
  }

  Future pilihTanggal() async {
    DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );

    if (picked != null) {
      tanggal.text =
          "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";

      setState(() {});
    }
  }

  Future simpan() async {
    final result = await ProfileService().updateProfile(
      id: id.toString(),
      nama: nama.text,
      email: email.text,
      noHp: noHp.text,
      tanggalLahir: tanggal.text,
      jenisKelamin: jenisKelamin,
      alamat: alamat.text,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result["message"]),
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    loadProfile();
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil Saya"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 60,
                backgroundColor: Color(0xff00897B),
                child: Icon(
                  Icons.person,
                  size: 70,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                nama.text,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              TextField(
                controller: nama,
                decoration: const InputDecoration(
                  labelText: "Nama Lengkap",
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: "Email",
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: noHp,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: "Nomor HP",
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: tanggal,
                readOnly: true,
                onTap: pilihTanggal,
                decoration: const InputDecoration(
                  labelText: "Tanggal Lahir",
                  prefixIcon: Icon(Icons.calendar_month),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
                value: jenisKelamin,
                decoration: const InputDecoration(
                  labelText: "Jenis Kelamin",
                  prefixIcon: Icon(Icons.people),
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: "Laki-laki",
                    child: Text("Laki-laki"),
                  ),
                  DropdownMenuItem(
                    value: "Perempuan",
                    child: Text("Perempuan"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    jenisKelamin = value!;
                  });
                },
              ),
              const SizedBox(height: 15),
              TextField(
                controller: alamat,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: "Alamat",
                  prefixIcon: Icon(Icons.home),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: simpan,
                  icon: const Icon(Icons.save),
                  label: const Text(
                    "SIMPAN PERUBAHAN",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
