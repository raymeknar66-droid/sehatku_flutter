import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:sehatku/models/berita_model.dart';
import 'package:sehatku/screens/admin/edit_berita_screen.dart';
import 'package:sehatku/screens/admin/tambah_berita_screen.dart';

class AdminBeritaScreen extends StatefulWidget {
  const AdminBeritaScreen({super.key});

  @override
  State<AdminBeritaScreen> createState() => _AdminBeritaScreenState();
}

class _AdminBeritaScreenState extends State<AdminBeritaScreen> {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  List<BeritaModel> list = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    getData();
  }

  Future<void> getData() async {
    setState(() {
      loading = true;
    });

    try {
      final response = await http.get(
        Uri.parse(
          "$baseUrl/admin_get_berita.php",
        ),
      );

      final json = jsonDecode(response.body);

      if (json["success"] == true) {
        list = (json["data"] as List)
            .map(
              (e) => BeritaModel.fromJson(e),
            )
            .toList();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );
    }

    if (!mounted) return;

    setState(() {
      loading = false;
    });
  }

  Future<void> hapus(String id) async {
    try {
      await http.post(
        Uri.parse(
          "$baseUrl/admin_hapus_berita.php",
        ),
        body: {
          "id": id,
        },
      );

      getData();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Berita berhasil dihapus",
          ),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );
    }
  }

  Future<void> konfirmasiHapus(String id) async {
    bool? ya = await showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Konfirmasi"),
          content: const Text(
            "Yakin ingin menghapus berita ini?",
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
      hapus(id);
    }
  }

  Widget card(BeritaModel berita) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            berita.gambar,
            width: 70,
            height: 70,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 70,
                height: 70,
                color: Colors.grey.shade300,
                child: const Icon(Icons.image),
              );
            },
          ),
        ),
        title: Text(
          berita.judul,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          berita.isi,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: PopupMenuButton<int>(
          onSelected: (value) async {
            if (value == 1) {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditBeritaScreen(
                    berita: berita,
                  ),
                ),
              );

              if (result == true) {
                getData();
              }
            }

            if (value == 2) {
              konfirmasiHapus(
                berita.id.toString(),
              );
            }
          },
          itemBuilder: (_) => const [
            PopupMenuItem(
              value: 1,
              child: Text("Edit"),
            ),
            PopupMenuItem(
              value: 2,
              child: Text("Hapus"),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kelola Berita"),
        centerTitle: true,
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : RefreshIndicator(
              onRefresh: getData,
              child: list.isEmpty
                  ? const Center(
                      child: Text(
                        "Belum ada berita",
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(15),
                      itemCount: list.length,
                      itemBuilder: (context, index) {
                        return card(
                          list[index],
                        );
                      },
                    ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xff00897B),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TambahBeritaScreen(),
            ),
          );

          if (result == true) {
            getData();
          }
        },
        icon: const Icon(Icons.add),
        label: const Text(
          "Tambah",
        ),
      ),
    );
  }
}
