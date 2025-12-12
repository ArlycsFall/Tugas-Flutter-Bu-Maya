import 'package:flare/beranda%20tiga/home_menu.dart';
import 'package:flare/beranda%20tiga/tugas101125.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// Asumsikan Anda punya file untuk setiap halaman tugas
// import 'package:contoh_dua_home/pages/tugas1_page.dart';

class BerandaTiga extends StatelessWidget {
  const BerandaTiga({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TUGAS(10/11/2025)'),
        backgroundColor: const Color.fromARGB(255, 255, 18, 152),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Beranda-3', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigasi ke halaman Kelas1
                Get.to(() => const HomeMenu());
              },
              child: const Text('Ke Contoh yang ibu kasih'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Navigasi ke halaman Kelas1
                Get.to(() => const Tugas101125());
              },
              child: const Text('Ke Tugas 101125'),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
