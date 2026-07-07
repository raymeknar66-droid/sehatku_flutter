import 'package:flutter/material.dart';
import 'package:sehatku/services/pendaftaran_service.dart';
import 'package:sehatku/screens/pendaftaran/riwayat_pendaftaran_screen.dart';

class PendaftaranScreen extends StatefulWidget {
  const PendaftaranScreen({super.key});

  @override
  State<PendaftaranScreen> createState() => _PendaftaranScreenState();
}

class _PendaftaranScreenState extends State<PendaftaranScreen> {
  final nama = TextEditingController();
  final nik = TextEditingController();
  final telepon = TextEditingController();
  final alamat = TextEditingController();
  final rumahSakit = TextEditingController();
  final poli = TextEditingController();
  final keluhan = TextEditingController();

  final tanggalLahir = TextEditingController();
  final tanggalKunjungan = TextEditingController();

  String jenisKelamin = "Laki-laki";

  bool loading = false;

  Future pilihTanggal(TextEditingController controller) async {
    DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );

    if (picked != null) {
      controller.text =
          "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
    }
  }

  Future simpan() async {
    if (nama.text.isEmpty ||
        nik.text.isEmpty ||
        telepon.text.isEmpty ||
        alamat.text.isEmpty ||
        rumahSakit.text.isEmpty ||
        poli.text.isEmpty ||
        keluhan.text.isEmpty ||
        tanggalLahir.text.isEmpty ||
        tanggalKunjungan.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Semua data wajib diisi"),
        ),
      );

      return;
    }

    setState(() {
      loading = true;
    });

    final result = await PendaftaranService().simpanPendaftaran(
      nama: nama.text,
      nik: nik.text,
      tanggalLahir: tanggalLahir.text,
      jenisKelamin: jenisKelamin,
      telepon: telepon.text,
      alamat: alamat.text,
      rumahSakit: rumahSakit.text,
      poli: poli.text,
      tanggalKunjungan: tanggalKunjungan.text,
      keluhan: keluhan.text,
    );

    setState(() {
      loading = false;
    });

    if (result["success"] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Pendaftaran berhasil"),
          backgroundColor: Colors.green,
        ),
      );

      nama.clear();
      nik.clear();
      telepon.clear();
      alamat.clear();
      rumahSakit.clear();
      poli.clear();
      keluhan.clear();
      tanggalLahir.clear();
      tanggalKunjungan.clear();

      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result["message"]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pendaftaran"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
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
                controller: nik,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "NIK",
                  prefixIcon: Icon(Icons.badge),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: tanggalLahir,
                readOnly: true,
                onTap: () => pilihTanggal(tanggalLahir),
                decoration: const InputDecoration(
                  labelText: "Tanggal Lahir",
                  prefixIcon: Icon(Icons.calendar_today),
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
                controller: telepon,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: "Nomor Telepon",
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: alamat,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Alamat",
                  prefixIcon: Icon(Icons.home),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: rumahSakit,
                decoration: const InputDecoration(
                  labelText: "Rumah Sakit",
                  prefixIcon: Icon(Icons.local_hospital),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: poli,
                decoration: const InputDecoration(
                  labelText: "Poli Tujuan",
                  prefixIcon: Icon(Icons.medical_services),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: tanggalKunjungan,
                readOnly: true,
                onTap: () => pilihTanggal(tanggalKunjungan),
                decoration: const InputDecoration(
                  labelText: "Tanggal Kunjungan",
                  prefixIcon: Icon(Icons.event),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: keluhan,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: "Keluhan",
                  prefixIcon: Icon(Icons.edit_note),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RiwayatPendaftaranScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.history),
                  label: const Text(
                    "LIHAT RIWAYAT PENDAFTARAN",
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: loading ? null : simpan,
                  child: loading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text(
                          "DAFTAR SEKARANG",
                          style: TextStyle(
                            fontSize: 18,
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
