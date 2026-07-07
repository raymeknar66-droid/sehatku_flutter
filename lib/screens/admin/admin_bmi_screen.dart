import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../models/bmi_model.dart';
import 'detail_bmi_screen.dart';

class AdminBmiScreen extends StatefulWidget {
  const AdminBmiScreen({super.key});

  @override
  State<AdminBmiScreen> createState() => _AdminBmiScreenState();
}

class _AdminBmiScreenState extends State<AdminBmiScreen> {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  List<BmiModel> list = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    getData();
  }

  Future<void> getData() async {
    final response = await http.get(
      Uri.parse(
        "$baseUrl/admin_get_bmi.php",
      ),
    );

    final json = jsonDecode(response.body);

    if (json["success"] == true) {
      list = (json["data"] as List)
          .map(
            (e) => BmiModel.fromJson(e),
          )
          .toList();
    }

    if (!mounted) return;

    setState(() {
      loading = false;
    });
  }

  Color warna(String kategori) {
    if (kategori == "Normal") {
      return Colors.green;
    }

    if (kategori == "Kurus") {
      return Colors.orange;
    }

    if (kategori == "Kelebihan Berat Badan") {
      return Colors.deepOrange;
    }

    return Colors.red;
  }

  Widget card(BmiModel bmi) {
    return Card(
      margin: const EdgeInsets.only(
        bottom: 15,
      ),
      child: ListTile(
        onTap: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailBmiScreen(
                data: bmi,
              ),
            ),
          );

          if (result == true) {
            getData();
          }
        },
        leading: CircleAvatar(
          backgroundColor: warna(bmi.kategori),
          child: const Icon(
            Icons.favorite,
            color: Colors.white,
          ),
        ),
        title: Text(
          bmi.nama,
        ),
        subtitle: Text(
          "BMI : ${bmi.bmi.toStringAsFixed(2)}",
        ),
        trailing: Chip(
          backgroundColor: warna(bmi.kategori),
          label: Text(
            bmi.kategori,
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
          "Kelola BMI",
        ),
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
                        "Belum ada riwayat BMI",
                        style: TextStyle(
                          fontSize: 18,
                        ),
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
