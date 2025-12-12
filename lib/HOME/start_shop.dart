import 'package:flare/Shop/mainShop.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import '../shop/home_menu.dart';

// Asumsikan Anda punya file untuk setiap halaman tugas
// import 'package:contoh_dua_home/pages/tugas1_page.dart';

class StartShop extends StatelessWidget {
  const StartShop({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Start Shipping'),
        backgroundColor: Colors.amber,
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
                Get.to(() => const MainShop());
              },
              child: const Text('Ke Kelas 1'),
            ),
            const SizedBox(height: 10),
            // ElevatedButton(
            //   onPressed: () {
            //     // Navigasi ke halaman Kelas1
            //     Get.to(() => HomeMenu());
            //   },
            //   child: const Text('Ke Kelas 1'),
            // ),
            // const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
