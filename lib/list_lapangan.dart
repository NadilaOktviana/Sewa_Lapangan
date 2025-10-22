import 'package:flutter/material.dart';
import 'package:sewa_lapangan/lapangan_detail.dart';
import 'package:sewa_lapangan/package.duration.dart';

class SportsCourtsPage extends StatelessWidget {
  const SportsCourtsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> courts = [
      {
        "image": "assets/images/image2.png",
        "name": "Futsal Court A",
        "details": "Indoor • Air Conditioned",
        "price": "Rp 50,000/hour",
        "rating": 4.8,
      },
      {
        "image": "assets/images/image3.png",
        "name": "Basketball Court B",
        "details": "Outdoor • Premium Floor",
        "price": "Rp 75,000/hour",
        "rating": 4.7,
      },
      {
        "image": "assets/images/image4.png",
        "name": "Badminton Court C",
        "details": "Indoor • Wooden Floor",
        "price": "Rp 45,000/hour",
        "rating": 4.9,
      },
      {
        "image": "assets/images/image5.png",
        "name": "Tennis Court D",
        "details": "Outdoor • Hard Surface",
        "price": "Rp 80,000/hour",
        "rating": 4.6,
      },
      {
        "image": "assets/images/image6.png",
        "name": "Volleyball Court E",
        "details": "Indoor • Synthetic Floor",
        "price": "Rp 60,000/hour",
        "rating": 4.5,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Sports Courts",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: courts.length,
          itemBuilder: (context, index) {
            final court = courts[index];
            return GestureDetector(
              onTap: () {
                // klik container = buka detail lapangan
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LapanganDetailPage(
                      image: court["image"],
                      name: court["name"],
                      details: court["details"],
                      price: court["price"],
                    ),
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: Image.asset(
                        court["image"],
                        height: 160,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                court["name"],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    court["rating"].toString(),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            court["details"],
                            style: const TextStyle(color: Colors.black54),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                court["price"],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  // Klik tombol "Select" => kirim data lapangan ke PackageDurationPage
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => PackageDurationPage(
                                        courtData: court, // <=== kirim data lapangan
                                      ),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.black,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 8,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: const Text(
                                  "Select",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
