import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MapsScreen extends StatelessWidget {
  const MapsScreen({super.key});

  Future<void> bukaMaps(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception("Tidak dapat membuka Google Maps");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: const Text("Rumah Sakit di Bali"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            "Rumah Sakit Rekomendasi",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Pilih rumah sakit yang ingin Anda kunjungi. Tekan tombol Buka Maps untuk langsung menuju lokasi menggunakan Google Maps.",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 25),
          rumahSakitCard(
            "RSUP Prof. Dr. I.G.N.G. Ngoerah",
            "Denpasar",
            "Rumah sakit rujukan nasional di Provinsi Bali yang menyediakan pelayanan kesehatan lengkap dengan berbagai dokter spesialis dan fasilitas medis modern.",
            "https://www.google.com/maps/search/?api=1&query=RSUP+Prof+Dr+IGN+Ngoerah+Denpasar",
          ),
          const SizedBox(height: 18),
          rumahSakitCard(
            "Bali Mandara Hospital",
            "Denpasar",
            "Rumah sakit milik Pemerintah Provinsi Bali dengan pelayanan kesehatan yang modern, nyaman, serta didukung tenaga medis profesional.",
            "https://www.google.com/maps/search/?api=1&query=Bali+Mandara+Hospital",
          ),
          const SizedBox(height: 18),
          rumahSakitCard(
            "RS Kasih Ibu",
            "Denpasar",
            "Rumah sakit swasta yang memiliki berbagai layanan spesialis, fasilitas rawat inap, IGD 24 jam, laboratorium, dan radiologi.",
            "https://www.google.com/maps/search/?api=1&query=RS+Kasih+Ibu+Denpasar",
          ),
          const SizedBox(height: 18),
          rumahSakitCard(
            "RS BaliMed",
            "Denpasar",
            "Rumah sakit yang dikenal dengan pelayanan cepat, tenaga medis profesional, serta fasilitas kesehatan yang lengkap.",
            "https://www.google.com/maps/search/?api=1&query=RS+BaliMed",
          ),
          const SizedBox(height: 18),
          rumahSakitCard(
            "RSU Sanjiwani",
            "Gianyar",
            "Rumah sakit umum daerah Kabupaten Gianyar yang melayani masyarakat dengan berbagai layanan kesehatan dan spesialis.",
            "https://www.google.com/maps/search/?api=1&query=RSU+Sanjiwani+Gianyar",
          ),
          const SizedBox(height: 18),
          rumahSakitCard(
            "RSUD Tabanan",
            "Tabanan",
            "Rumah sakit umum daerah yang menjadi salah satu pusat pelayanan kesehatan masyarakat Kabupaten Tabanan.",
            "https://www.google.com/maps/search/?api=1&query=RSUD+Tabanan",
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget rumahSakitCard(
    String nama,
    String lokasi,
    String deskripsi,
    String url,
  ) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color(0xff00897B),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(
                    Icons.local_hospital,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        nama,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: const [
                          Icon(
                            Icons.location_on,
                            color: Colors.red,
                            size: 18,
                          ),
                          SizedBox(width: 5),
                          Text(
                            "Bali",
                            style: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: const [
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star_half, color: Colors.amber),
                SizedBox(width: 8),
                Text(
                  "4.8",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                const Icon(
                  Icons.place,
                  color: Color(0xff00897B),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    lokasi,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Text(
              deskripsi,
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontSize: 15,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: () {
                  bukaMaps(url);
                },
                icon: const Icon(Icons.map),
                label: const Text(
                  "BUKA GOOGLE MAPS",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
