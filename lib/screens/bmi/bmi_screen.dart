import 'package:flutter/material.dart';
import 'package:sehatku/screens/bmi/riwayat_bmi_screen.dart';
import 'package:sehatku/services/bmi_service.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  final nama = TextEditingController();
  final berat = TextEditingController();
  final tinggi = TextEditingController();

  double hasilBMI = 0;

  String kategori = "";

  String saran = "";

  bool loading = false;

  void hitungBMI() {
    if (nama.text.isEmpty || berat.text.isEmpty || tinggi.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Semua data wajib diisi"),
        ),
      );
      return;
    }

    double bb = double.parse(berat.text);
    double tb = double.parse(tinggi.text) / 100;

    double bmi = bb / (tb * tb);

    String kategoriBMI;
    String saranBMI;

    if (bmi < 18.5) {
      kategoriBMI = "Kurus";

      saranBMI =
          "Berat badan Anda berada di bawah batas normal. Perbanyak konsumsi makanan bergizi seimbang, tingkatkan asupan protein, vitamin, mineral, dan lakukan olahraga ringan secara rutin agar berat badan meningkat secara sehat.";
    } else if (bmi < 25) {
      kategoriBMI = "Normal";

      saranBMI =
          "Selamat! Berat badan Anda termasuk ideal. Pertahankan pola makan sehat, olahraga minimal 30 menit setiap hari, tidur cukup, dan minum air putih yang cukup agar kondisi tubuh tetap prima.";
    } else if (bmi < 30) {
      kategoriBMI = "Kelebihan Berat Badan";

      saranBMI =
          "Berat badan Anda mulai melebihi batas ideal. Kurangi makanan tinggi gula dan lemak, perbanyak buah dan sayuran, serta tingkatkan aktivitas fisik secara rutin.";
    } else {
      kategoriBMI = "Obesitas";

      saranBMI =
          "Nilai BMI menunjukkan kategori obesitas. Disarankan mulai menerapkan pola hidup sehat, mengurangi makanan cepat saji, rutin berolahraga, dan berkonsultasi dengan dokter apabila diperlukan.";
    }

    setState(() {
      hasilBMI = bmi;
      kategori = kategoriBMI;
      saran = saranBMI;
    });
  }

  Future simpanBMI() async {
    if (hasilBMI == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Hitung BMI terlebih dahulu"),
        ),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    final result = await BmiService().simpanBMI(
      nama: nama.text,
      berat: berat.text,
      tinggi: tinggi.text,
      bmi: hasilBMI.toStringAsFixed(2),
      kategori: kategori,
      saran: saran,
    );

    setState(() {
      loading = false;
    });

    if (result["success"] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("BMI berhasil disimpan"),
          backgroundColor: Colors.green,
        ),
      );

      nama.clear();
      berat.clear();
      tinggi.clear();

      setState(() {
        hasilBMI = 0;
        kategori = "";
        saran = "";
      });

      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result["message"]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hitung BMI"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                controller: nama,
                decoration: const InputDecoration(
                  labelText: "Nama Lengkap",
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: berat,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Berat Badan (Kg)",
                  prefixIcon: Icon(Icons.monitor_weight),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: tinggi,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Tinggi Badan (Cm)",
                  prefixIcon: Icon(Icons.height),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: hitungBMI,
                  icon: const Icon(Icons.calculate),
                  label: const Text(
                    "HITUNG BMI",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              if (hasilBMI != 0)
                Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Text(
                          "HASIL BMI",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          hasilBMI.toStringAsFixed(2),
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          kategori,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          saran,
                          textAlign: TextAlign.justify,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 25),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton.icon(
                            onPressed: loading ? null : simpanBMI,
                            icon: const Icon(Icons.save),
                            label: loading
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                : const Text(
                                    "SIMPAN",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: OutlinedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const RiwayatBmiScreen(),
                                ),
                              );
                            },
                            icon: const Icon(Icons.history),
                            label: const Text(
                              "RIWAYAT BMI",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
