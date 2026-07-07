import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../models/bmi_model.dart';

class DetailBmiScreen extends StatefulWidget {
  final BmiModel data;

  const DetailBmiScreen({
    super.key,
    required this.data,
  });

  @override
  State<DetailBmiScreen> createState() => _DetailBmiScreenState();
}

class _DetailBmiScreenState extends State<DetailBmiScreen> {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  Future<void> hapus() async {
    final response = await http.post(
      Uri.parse(
        "$baseUrl/admin_hapus_bmi.php",
      ),
      body: {
        "id": widget.data.id.toString(),
      },
    );

    final json = jsonDecode(response.body);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          json["message"],
        ),
      ),
    );

    Navigator.pop(context, true);
  }

  Widget item(
    String title,
    String value,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Detail BMI",
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            item(
              "Nama",
              widget.data.nama,
            ),
            item(
              "Berat Badan",
              "${widget.data.berat} Kg",
            ),
            item(
              "Tinggi Badan",
              "${widget.data.tinggi} Cm",
            ),
            item(
              "BMI",
              widget.data.bmi.toStringAsFixed(2),
            ),
            item(
              "Kategori",
              widget.data.kategori,
            ),
            item(
              "Saran",
              widget.data.saran,
            ),
            item(
              "Tanggal",
              widget.data.createdAt,
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                onPressed: () async {
                  bool? ya = await showDialog<bool>(
                    context: context,
                    builder: (_) {
                      return AlertDialog(
                        title: const Text("Konfirmasi"),
                        content: const Text(
                          "Yakin ingin menghapus riwayat BMI ini?",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context, false);
                            },
                            child: const Text("Batal"),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context, true);
                            },
                            child: const Text("Hapus"),
                          ),
                        ],
                      );
                    },
                  );

                  if (ya == true) {
                    hapus();
                  }
                },
                icon: const Icon(
                  Icons.delete,
                  color: Colors.white,
                ),
                label: const Text(
                  "HAPUS RIWAYAT BMI",
                  style: TextStyle(
                    color: Colors.white,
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
    );
  }
}
