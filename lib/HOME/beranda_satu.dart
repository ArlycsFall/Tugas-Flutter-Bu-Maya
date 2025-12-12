import 'package:flare/beranda%20satu/201025.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// Asumsikan Anda punya file untuk setiap halaman tugas
// import 'package:contoh_dua_home/pages/tugas1_page.dart';
import '../beranda satu/kelas1.dart';
import '../beranda satu/kelas2.dart';
import '../beranda satu/kelasCtrl.dart';

class BerandaSatu extends StatelessWidget {
  const BerandaSatu({super.key});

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
                Get.to(() => const Kelas1());
              },
              child: const Text('Ke Kelas 1'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Navigasi ke halaman Kelas2
                Get.to(() => const Kelas2());
              },
              child: const Text('Ke Kelas 2'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Navigasi ke halaman KelasCtrl
                Get.to(() => const Kelasctrl());
              },
              child: const Text('Ke Kelas Controller'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Navigasi ke halaman KelasCtrl
                Get.to(() => const hariIni());
              },
              child: const Text('Ke 201025'),
            ),
          ],
        ),
      ),
    );
  }
}
