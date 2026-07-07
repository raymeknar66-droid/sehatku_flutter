import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:sehatku/models/pelayanan_model.dart';

class DetailPelayananScreen extends StatelessWidget {
  final PelayananModel pelayanan;

  const DetailPelayananScreen({
    super.key,
    required this.pelayanan,
  });

  Future<void> bukaMaps() async {
    final Uri uri = Uri.parse(pelayanan.maps);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception("Tidak dapat membuka Google Maps");
    }
  }

  Widget item(
    IconData icon,
    String judul,
    String isi,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xff00897B),
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),
        title: Text(
          judul,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(isi),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: Text(pelayanan.nama),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl: pelayanan.gambar,
              width: double.infinity,
              height: 260,
              fit: BoxFit.cover,
              placeholder: (context, url) => const SizedBox(
                height: 260,
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                height: 260,
                color: Colors.grey.shade300,
                child: const Center(
                  child: Icon(
                    Icons.image_not_supported,
                    size: 70,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    pelayanan.nama,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  item(
                    Icons.access_time,
                    "Jam Operasional",
                    pelayanan.jamOperasional,
                  ),
                  item(
                    Icons.person,
                    "Dokter Penanggung Jawab",
                    pelayanan.dokter,
                  ),
                  item(
                    Icons.local_hospital,
                    "Fasilitas",
                    pelayanan.fasilitas,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Deskripsi Pelayanan",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    pelayanan.deskripsi,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.7,
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: bukaMaps,
                      icon: const Icon(Icons.location_on),
                      label: const Text(
                        "BUKA GOOGLE MAPS",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
