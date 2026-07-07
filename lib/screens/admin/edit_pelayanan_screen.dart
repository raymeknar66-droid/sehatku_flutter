import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:sehatku/models/pelayanan_model.dart';

class EditPelayananScreen extends StatefulWidget {
  final PelayananModel pelayanan;

  const EditPelayananScreen({
    super.key,
    required this.pelayanan,
  });

  @override
  State<EditPelayananScreen> createState() => _EditPelayananScreenState();
}

class _EditPelayananScreenState extends State<EditPelayananScreen> {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  final nama = TextEditingController();
  final gambar = TextEditingController();
  final jam = TextEditingController();
  final dokter = TextEditingController();
  final fasilitas = TextEditingController();
  final deskripsi = TextEditingController();
  final maps = TextEditingController();

  bool loading = false;

  @override
  void initState() {
    super.initState();

    nama.text = widget.pelayanan.nama;
    gambar.text = widget.pelayanan.gambar;
    jam.text = widget.pelayanan.jamOperasional;
    dokter.text = widget.pelayanan.dokter;
    fasilitas.text = widget.pelayanan.fasilitas;
    deskripsi.text = widget.pelayanan.deskripsi;
    maps.text = widget.pelayanan.maps;
  }

  Future<void> simpan() async {
    if (nama.text.isEmpty ||
        gambar.text.isEmpty ||
        jam.text.isEmpty ||
        dokter.text.isEmpty ||
        fasilitas.text.isEmpty ||
        deskripsi.text.isEmpty ||
        maps.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Semua data wajib diisi",
          ),
        ),
      );

      return;
    }

    setState(() {
      loading = true;
    });

    try {
      final response = await http.post(
        Uri.parse(
          "$baseUrl/admin_edit_pelayanan.php",
        ),
        body: {
          "id": widget.pelayanan.id.toString(),
          "nama": nama.text,
          "gambar": gambar.text,
          "jam_operasional": jam.text,
          "dokter": dokter.text,
          "fasilitas": fasilitas.text,
          "deskripsi": deskripsi.text,
          "maps": maps.text,
        },
      );

      final json = jsonDecode(response.body);

      if (!mounted) return;

      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            json["message"],
          ),
        ),
      );

      if (json["success"] == true) {
        Navigator.pop(
          context,
          true,
        );
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );
    }
  }

  Widget input(
    TextEditingController controller,
    String label,
    IconData icon, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 18,
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Edit Pelayanan",
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            input(
              nama,
              "Nama Pelayanan",
              Icons.local_hospital,
            ),
            input(
              gambar,
              "URL Gambar",
              Icons.image,
            ),
            input(
              jam,
              "Jam Operasional",
              Icons.access_time,
            ),
            input(
              dokter,
              "Dokter",
              Icons.person,
            ),
            input(
              fasilitas,
              "Fasilitas",
              Icons.medical_services,
            ),
            input(
              maps,
              "Google Maps",
              Icons.map,
            ),
            input(
              deskripsi,
              "Deskripsi",
              Icons.description,
              maxLines: 8,
            ),
            const SizedBox(
              height: 25,
            ),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: loading ? null : simpan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff00897B),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                icon: loading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(
                        Icons.save,
                        color: Colors.white,
                      ),
                label: Text(
                  loading ? "MENYIMPAN..." : "SIMPAN PERUBAHAN",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            const Card(
              child: ListTile(
                leading: Icon(
                  Icons.info,
                  color: Color(0xff00897B),
                ),
                title: Text("Contoh Google Maps"),
                subtitle: Text(
                  "https://www.google.com/maps/search/?api=1&query=Rumah+Sakit",
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    nama.dispose();
    gambar.dispose();
    jam.dispose();
    dokter.dispose();
    fasilitas.dispose();
    deskripsi.dispose();
    maps.dispose();
    super.dispose();
  }
}
