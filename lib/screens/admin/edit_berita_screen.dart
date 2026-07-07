import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:sehatku/models/berita_model.dart';

class EditBeritaScreen extends StatefulWidget {
  final BeritaModel berita;

  const EditBeritaScreen({
    super.key,
    required this.berita,
  });

  @override
  State<EditBeritaScreen> createState() => _EditBeritaScreenState();
}

class _EditBeritaScreenState extends State<EditBeritaScreen> {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  final judul = TextEditingController();
  final isi = TextEditingController();
  final gambar = TextEditingController();

  bool loading = false;

  @override
  void initState() {
    super.initState();

    judul.text = widget.berita.judul;
    isi.text = widget.berita.isi;
    gambar.text = widget.berita.gambar;
  }

  Future<void> simpan() async {
    if (judul.text.isEmpty || isi.text.isEmpty || gambar.text.isEmpty) {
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

    try {
      final response = await http.post(
        Uri.parse(
          "$baseUrl/admin_edit_berita.php",
        ),
        body: {
          "id": widget.berita.id.toString(),
          "judul": judul.text,
          "isi": isi.text,
          "gambar": gambar.text,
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
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Terjadi kesalahan : $e",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Berita"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            TextField(
              controller: judul,
              decoration: const InputDecoration(
                labelText: "Judul Berita",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: gambar,
              decoration: const InputDecoration(
                labelText: "URL Gambar",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Image.network(
              gambar.text,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 180,
                  color: Colors.grey.shade300,
                  child: const Center(
                    child: Icon(
                      Icons.image,
                      size: 60,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            TextField(
              controller: isi,
              maxLines: 10,
              decoration: const InputDecoration(
                labelText: "Isi Berita",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: loading ? null : simpan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff00897B),
                ),
                icon: loading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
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
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    judul.dispose();
    isi.dispose();
    gambar.dispose();
    super.dispose();
  }
}
