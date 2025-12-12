import 'package:flutter/material.dart';
import 'package:get/get.dart';
// Asumsikan Anda punya file untuk setiap halaman tugas
// import 'package:contoh_dua_home/pages/tugas1_page.dart';
import '../beranda lima/list_model.dart';


class BerandaLima extends StatelessWidget {
  const BerandaLima ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda 1'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Ini adalah Beranda 1', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigasi ke halaman Kelas1
                Get.to(() => const ListModel());
              },
              child: const Text('kw'),
            ),
          ],
        ),
      ),
    );
  }
}
