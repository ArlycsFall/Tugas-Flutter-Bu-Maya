import 'package:flutter/material.dart';
import 'package:get/get.dart'; // Untuk navigasi Get.to() [cite: 14]
import 'list_materi.dart'; // Import halaman List [cite: 15]
import 'map_materi.dart'; // Import halaman Map [cite: 16]

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Menu dan List")), // App bar [cite: 22]
      body: Container(
        padding: EdgeInsets.all(20), // Padding [cite: 23]
        child: Column(
          // Column untuk menyusun tombol [cite: 24, 26]
          children: [
            ElevatedButton(
              onPressed: () {
                Get.to(ListMateri()); // Navigasi ke ListMateri [cite: 32]
              },
              child: Text("List"), // Tombol List [cite: 36]
            ),
            SizedBox(height: 20), // Jarak [cite: 40]
            ElevatedButton(
              onPressed: () {
                Get.to(MapMateri()); // Navigasi ke MapMateri [cite: 46]
              },
              child: Text("Map"), // Tombol Map [cite: 50]
            ),
          ],
        ),
      ),
    );
  }
}
