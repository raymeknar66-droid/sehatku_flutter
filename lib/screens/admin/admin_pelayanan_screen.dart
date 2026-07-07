import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:sehatku/models/pelayanan_model.dart';
import 'package:sehatku/screens/admin/tambah_pelayanan_screen.dart';
import 'package:sehatku/screens/admin/edit_pelayanan_screen.dart';

class AdminPelayananScreen extends StatefulWidget {
  const AdminPelayananScreen({super.key});

  @override
  State<AdminPelayananScreen> createState() => _AdminPelayananScreenState();
}

class _AdminPelayananScreenState extends State<AdminPelayananScreen> {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  List<PelayananModel> list = [];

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
          "$baseUrl/admin_get_pelayanan.php",
        ),
      );

      final json = jsonDecode(response.body);

      if (json["success"] == true) {
        list = (json["data"] as List)
            .map(
              (e) => PelayananModel.fromJson(e),
            )
            .toList();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }

    if (!mounted) return;

    setState(() {
      loading = false;
    });
  }

  Future<void> hapus(String id) async {
    await http.post(
      Uri.parse(
        "$baseUrl/admin_hapus_pelayanan.php",
      ),
      body: {
        "id": id,
      },
    );

    getData();
  }

  Future<void> konfirmasiHapus(String id) async {
    bool? ya = await showDialog<bool>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text(
            "Konfirmasi",
          ),
          content: const Text(
            "Yakin ingin menghapus pelayanan ini?",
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
      hapus(id);
    }
  }

  Widget card(
    PelayananModel pelayanan,
  ) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(
        bottom: 15,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            pelayanan.gambar,
            width: 70,
            height: 70,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stack) {
              return Container(
                width: 70,
                height: 70,
                color: Colors.grey.shade300,
                child: const Icon(
                  Icons.local_hospital,
                ),
              );
            },
          ),
        ),
        title: Text(
          pelayanan.nama,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          pelayanan.dokter,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: PopupMenuButton<int>(
          onSelected: (value) async {
            if (value == 1) {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditPelayananScreen(
                    pelayanan: pelayanan,
                  ),
                ),
              );

              if (result == true) {
                getData();
              }
            }

            if (value == 2) {
              konfirmasiHapus(
                pelayanan.id.toString(),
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
        title: const Text("Kelola Pelayanan"),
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
                        "Belum ada data pelayanan",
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
        icon: const Icon(Icons.add),
        label: const Text("Tambah"),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TambahPelayananScreen(),
            ),
          );

          if (result == true) {
            getData();
          }
        },
      ),
    );
  }
}
