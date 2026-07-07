import 'package:flutter/material.dart';
import 'package:sehatku/models/berita_model.dart';

class DetailBeritaScreen extends StatelessWidget {
  final BeritaModel berita;

  const DetailBeritaScreen({
    super.key,
    required this.berita,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Berita"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            berita.gambar.isNotEmpty
                ? Image.network(
                    berita.gambar,
                    width: double.infinity,
                    height: 230,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 230,
                        color: Colors.grey.shade300,
                        child: const Icon(
                          Icons.image,
                          size: 80,
                        ),
                      );
                    },
                  )
                : Container(
                    height: 230,
                    color: Colors.grey.shade300,
                    child: const Icon(
                      Icons.image,
                      size: 80,
                    ),
                  ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                berita.judul,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                berita.createdAt,
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                berita.isi,
                style: const TextStyle(
                  fontSize: 17,
                  height: 1.6,
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
