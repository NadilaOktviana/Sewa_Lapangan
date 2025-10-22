import 'package:flutter/material.dart';
import 'package:sewa_lapangan/package.duration.dart'; // pastikan path sesuai

class LapanganDetailPage extends StatelessWidget {
  final String image;
  final String name;
  final String details;
  final String price;

  const LapanganDetailPage({
    super.key,
    required this.image,
    required this.name,
    required this.details,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, 
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView( // ✅ agar tidak overflow di layar kecil
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Gambar Lapangan
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                image,
                height: 260,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // ✅ Nama Lapangan dan Harga
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                      color: Colors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  price,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.black,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // ✅ Detail Singkat
            Text(
              details,
              style: const TextStyle(
                color: Colors.black54,
                fontSize: 14,
                height: 1.4,
              ),
            ),

            const SizedBox(height: 15),

            // ✅ Deskripsi tambahan
            const Text(
              "This is one of our premium sports courts with high-quality surface and lighting for an enjoyable experience. Suitable for matches, tournaments, or friendly games.",
              textAlign: TextAlign.left,
              style: TextStyle(
                color: Colors.black54,
                height: 1.5,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 30),

            // ✅ Tombol Aksi
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Kirim data lapangan ke halaman PackageDurationPage
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PackageDurationPage(
                            courtData: {
                              'image': image,
                              'name': name,
                              'details': details,
                              'price': price,
                            },
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text(
                      "Select",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
