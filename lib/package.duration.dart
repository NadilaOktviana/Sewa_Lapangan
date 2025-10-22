import 'package:flutter/material.dart';
import 'order_summary.dart'; // <== pastikan file ini sudah kamu buat

class PackageDurationPage extends StatelessWidget {
  final Map<String, dynamic> courtData; // <== menerima data dari halaman sebelumnya

  const PackageDurationPage({super.key, required this.courtData});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> packages = [
      {
        'title': '1 Hour',
        'subtitle': 'Perfect for training',
        'price': 'Rp 50,000',
      },
      {
        'title': '2 Hours',
        'subtitle': 'Best value for groups',
        'price': 'Rp 100,000',
      },
      {
        'title': '3 Hours',
        'subtitle': 'Great for tournaments',
        'price': 'Rp 150,000',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Package Duration",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: packages.map((pkg) {
            return GestureDetector(
              onTap: () {
                // Saat user pilih durasi, kirim data ke halaman Order Summary
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OrderSummaryPage(
                      courtData: courtData,
                      selectedPackage: pkg,
                    ),
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black12),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  title: Text(
                    pkg['title']!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(
                    pkg['subtitle']!,
                    style: const TextStyle(color: Colors.black54, fontSize: 13),
                  ),
                  trailing: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        pkg['price']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const Text(
                        'per session',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
