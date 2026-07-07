import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../models/pendaftaran_model.dart';

class DetailAdminPendaftaranScreen extends StatefulWidget {
  final PendaftaranModel data;

  const DetailAdminPendaftaranScreen({
    super.key,
    required this.data,
  });

  @override
  State<DetailAdminPendaftaranScreen> createState() =>
      _DetailAdminPendaftaranScreenState();
}

class _DetailAdminPendaftaranScreenState
    extends State<DetailAdminPendaftaranScreen> {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  late String status;

  @override
  void initState() {
    super.initState();
    status = widget.data.status;
  }

  Future updateStatus() async {
    final response = await http.post(
      Uri.parse(
        "$baseUrl/admin_update_status.php",
      ),
      body: {
        "id": widget.data.id.toString(),
        "status": status,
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

  Future hapus() async {
    final response = await http.post(
      Uri.parse(
        "$baseUrl/admin_hapus_pendaftaran.php",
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
          "Detail Pendaftaran",
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            item("Nama", widget.data.nama),
            item("NIK", widget.data.nik),
            item("Tanggal Lahir", widget.data.tanggalLahir),
            item("Jenis Kelamin", widget.data.jenisKelamin),
            item("Telepon", widget.data.telepon),
            item("Alamat", widget.data.alamat),
            item("Rumah Sakit", widget.data.rumahSakit),
            item("Poli", widget.data.poli),
            item("Tanggal", widget.data.tanggalKunjungan),
            item("Keluhan", widget.data.keluhan),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: status,
              decoration: InputDecoration(
                labelText: "Status Pendaftaran",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Menunggu",
                  child: Text("Menunggu"),
                ),
                DropdownMenuItem(
                  value: "Diproses",
                  child: Text("Diproses"),
                ),
                DropdownMenuItem(
                  value: "Selesai",
                  child: Text("Selesai"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  status = value!;
                });
              },
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                ),
                onPressed: updateStatus,
                icon: const Icon(
                  Icons.save,
                  color: Colors.white,
                ),
                label: const Text(
                  "UPDATE STATUS",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                onPressed: () async {
                  bool? ya = await showDialog(
                    context: context,
                    builder: (_) {
                      return AlertDialog(
                        title: const Text(
                          "Konfirmasi",
                        ),
                        content: const Text(
                          "Yakin ingin menghapus data ini?",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(
                                context,
                                false,
                              );
                            },
                            child: const Text(
                              "Batal",
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(
                                context,
                                true,
                              );
                            },
                            child: const Text(
                              "Hapus",
                            ),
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
                  "HAPUS DATA",
                  style: TextStyle(
                    color: Colors.white,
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
