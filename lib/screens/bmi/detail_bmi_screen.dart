import 'package:flutter/material.dart';
import 'package:sehatku/models/bmi_model.dart';

class DetailBmiScreen extends StatelessWidget {
  final BmiModel data;

  const DetailBmiScreen({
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
        title: const Text("Detail BMI"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            item("Nama", data.nama),
            item("Berat Badan", "${data.berat} Kg"),
            item("Tinggi Badan", "${data.tinggi} Cm"),
            item("Nilai BMI", data.bmi.toStringAsFixed(2)),
            item("Kategori", data.kategori),
            item("Saran", data.saran),
            item("Tanggal", data.createdAt),
          ],
        ),
      ),
    );
  }
}
