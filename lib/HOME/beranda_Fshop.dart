import 'package:flare/Fshop/menu_benda_auto_scroll.dart';
import 'package:flare/Fshop/navbarFshop.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flare/Fshop/menu_benda.dart'; //ini ga tau bener ataoe engga

// Asumsikan Anda punya file untuk setiap halaman tugas
// import 'package:contoh_dua_home/pages/tugas1_page.dart';

class StartFShop extends StatelessWidget {
  const StartFShop({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Start S-hopping'),
        backgroundColor: Colors.amber,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Mulai belanja di Fshop',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigasi ke halaman Kelas1
                Get.to(() => MenuBenda());
              },
              child: const Text('Static'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Navigasi ke halaman Kelas1
                Get.to(() => MenuBendaAutoScroll());
              },
              child: const Text('Auto Scroll'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Navigasi ke halaman Kelas1
                Get.to(() => Navbarfshop());
              },
              child: const Text('complete NavBar'),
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
