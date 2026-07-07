import 'package:flutter/material.dart';
import 'package:sehatku/models/bmi_model.dart';
import 'package:sehatku/services/bmi_service.dart';
import 'detail_bmi_screen.dart';

class RiwayatBmiScreen extends StatefulWidget {
  const RiwayatBmiScreen({super.key});

  @override
  State<RiwayatBmiScreen> createState() => _RiwayatBmiScreenState();
}

class _RiwayatBmiScreenState extends State<RiwayatBmiScreen> {
  late Future<List<BmiModel>> dataBMI;

  @override
  void initState() {
    super.initState();
    dataBMI = BmiService().getRiwayatBMI();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Riwayat BMI"),
        centerTitle: true,
      ),
      body: FutureBuilder<List<BmiModel>>(
        future: dataBMI,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString()),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("Belum ada riwayat BMI"),
            );
          }

          final data = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index];

              return Card(
                elevation: 4,
                margin: const EdgeInsets.only(bottom: 15),
                child: ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.favorite),
                  ),
                  title: Text(
                    item.nama,
                  ),
                  subtitle: Text(
                    "BMI : ${item.bmi.toStringAsFixed(2)}",
                  ),
                  trailing: Text(
                    item.kategori,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailBmiScreen(
                          data: item,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
