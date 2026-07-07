import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../models/pendaftaran_model.dart';
import 'detail_admin_pendaftaran_screen.dart';

class AdminPendaftaranScreen extends StatefulWidget {
  const AdminPendaftaranScreen({super.key});

  @override
  State<AdminPendaftaranScreen> createState() => _AdminPendaftaranScreenState();
}

class _AdminPendaftaranScreenState extends State<AdminPendaftaranScreen> {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  List<PendaftaranModel> list = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();

    getData();
  }

  Future getData() async {
    final response = await http.get(
      Uri.parse(
        "$baseUrl/admin_get_pendaftaran.php",
      ),
    );

    final json = jsonDecode(response.body);

    if (json["success"]) {
      list = (json["data"] as List)
          .map(
            (e) => PendaftaranModel.fromJson(e),
          )
          .toList();
    }

    setState(() {
      loading = false;
    });
  }

  Color warna(String status) {
    switch (status) {
      case "Diproses":
        return Colors.blue;

      case "Selesai":
        return Colors.green;

      default:
        return Colors.orange;
    }
  }

  Widget card(PendaftaranModel data) {
    return Card(
      margin: const EdgeInsets.only(
        bottom: 15,
      ),
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailAdminPendaftaranScreen(
                data: data,
              ),
            ),
          ).then((value) {
            getData();
          });
        },
        leading: CircleAvatar(
          backgroundColor: warna(data.status),
          child: const Icon(
            Icons.assignment,
            color: Colors.white,
          ),
        ),
        title: Text(
          data.nama,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(data.rumahSakit),
            Text(data.poli),
            Text(data.tanggalKunjungan),
          ],
        ),
        trailing: Chip(
          backgroundColor: warna(data.status),
          label: Text(
            data.status,
            style: const TextStyle(
              color: Colors.white,
            ),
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
          "Kelola Pendaftaran",
        ),
        centerTitle: true,
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : RefreshIndicator(
              onRefresh: () async {
                getData();
              },
              child: list.isEmpty
                  ? const Center(
                      child: Text(
                        "Belum ada data pendaftaran",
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
    );
  }
}
