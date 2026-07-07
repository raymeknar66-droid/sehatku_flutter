import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:sehatku/models/tips_model.dart';

class EditTipsScreen extends StatefulWidget {
  final TipsModel tips;

  const EditTipsScreen({
    super.key,
    required this.tips,
  });

  @override
  State<EditTipsScreen> createState() => _EditTipsScreenState();
}

class _EditTipsScreenState extends State<EditTipsScreen> {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  final judul = TextEditingController();
  final isi = TextEditingController();
  final gambar = TextEditingController();
  final icon = TextEditingController();

  bool loading = false;

  @override
  void initState() {
    super.initState();

    judul.text = widget.tips.judul;
    isi.text = widget.tips.isi;
    gambar.text = widget.tips.gambar;
    icon.text = widget.tips.icon;
  }

  Future<void> simpan() async {
    if (judul.text.isEmpty ||
        isi.text.isEmpty ||
        gambar.text.isEmpty ||
        icon.text.isEmpty) {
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
          "$baseUrl/admin_edit_tips.php",
        ),
        body: {
          "id": widget.tips.id.toString(),
          "judul": judul.text,
          "isi": isi.text,
          "gambar": gambar.text,
          "icon": icon.text,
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
            e.toString(),
          ),
        ),
      );
    }
  }

  Widget input(
    TextEditingController controller,
    String label,
    IconData iconData, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(iconData),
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
        title: const Text("Edit Tips"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            input(
              judul,
              "Judul Tips",
              Icons.title,
            ),
            input(
              isi,
              "Isi Tips",
              Icons.description,
              maxLines: 7,
            ),
            input(
              gambar,
              "URL Gambar",
              Icons.image,
            ),
            input(
              icon,
              "Nama Icon",
              Icons.star,
            ),
            const SizedBox(height: 25),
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
                        width: 20,
                        height: 20,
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
                title: Text("Contoh Nama Icon"),
                subtitle: Text(
                  "favorite\n"
                  "health_and_safety\n"
                  "spa\n"
                  "restaurant\n"
                  "water_drop\n"
                  "fitness_center\n"
                  "bed\n"
                  "eco\n"
                  "self_improvement",
                ),
              ),
            ),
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
    icon.dispose();
    super.dispose();
  }
}
