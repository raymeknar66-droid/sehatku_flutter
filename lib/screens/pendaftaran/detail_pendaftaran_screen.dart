import 'package:flutter/material.dart';
import 'package:sehatku/models/pendaftaran_model.dart';

class DetailPendaftaranScreen extends StatelessWidget {
  final PendaftaranModel data;

  const DetailPendaftaranScreen({
    super.key,
    required this.data,
  });

  Widget item(String judul, String isi) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(
          judul,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(isi),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Pendaftaran"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            item("Nama", data.nama),
            item("NIK", data.nik),
            item("Tanggal Lahir", data.tanggalLahir),
            item("Jenis Kelamin", data.jenisKelamin),
            item("Telepon", data.telepon),
            item("Alamat", data.alamat),
            item("Rumah Sakit", data.rumahSakit),
            item("Poli", data.poli),
            item("Tanggal Kunjungan", data.tanggalKunjungan),
            item("Keluhan", data.keluhan),
            item("Status", data.status),
            item("Dibuat", data.createdAt),
          ],
        ),
      ),
    );
  }
}
