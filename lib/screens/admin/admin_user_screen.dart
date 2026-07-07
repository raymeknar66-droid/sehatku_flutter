import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../models/user_model.dart';

class AdminUserScreen extends StatefulWidget {
  const AdminUserScreen({super.key});

  @override
  State<AdminUserScreen> createState() => _AdminUserScreenState();
}

class _AdminUserScreenState extends State<AdminUserScreen> {
  static const String baseUrl = "http://10.0.2.2/sehatku_api";

  List<UserModel> list = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    getData();
  }

  Future<void> getData() async {
    try {
      final response = await http.get(
        Uri.parse(
          "$baseUrl/admin_get_user.php",
        ),
      );

      final json = jsonDecode(response.body);

      if (json["success"] == true) {
        list = (json["data"] as List)
            .map(
              (e) => UserModel.fromJson(e),
            )
            .toList();
      }
    } catch (e) {
      debugPrint(e.toString());
    }

    if (!mounted) return;

    setState(() {
      loading = false;
    });
  }

  Future<void> hapus(String id) async {
    await http.post(
      Uri.parse(
        "$baseUrl/admin_hapus_user.php",
      ),
      body: {
        "id": id,
      },
    );

    getData();
  }

  Future<void> konfirmasi(UserModel user) async {
    bool? ya = await showDialog<bool>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Konfirmasi"),
          content: Text(
            "Hapus ${user.namaLengkap} ?",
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
      hapus(
        user.id.toString(),
      );
    }
  }

  Widget card(UserModel user) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(
        bottom: 15,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xff00897B),
          child: Text(
            user.namaLengkap.substring(0, 1).toUpperCase(),
            style: const TextStyle(
              color: Colors.white,
            ),
          ),
        ),
        title: Text(
          user.namaLengkap,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(user.username),
            Text(user.email),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(
            Icons.delete,
            color: Colors.red,
          ),
          onPressed: () {
            konfirmasi(user);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Kelola User",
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
                        "Belum ada data user",
                        style: TextStyle(fontSize: 18),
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
