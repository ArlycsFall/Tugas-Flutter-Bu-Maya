//soal4
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flare/beranda%20dua/controller/controllerSoal4.dart';

class Soal4 extends StatelessWidget {
  const Soal4({super.key});

  @override
  Widget build(BuildContext context) {
    final Controllersoal4 C = Get.put(Controllersoal4());
    return Scaffold(
      appBar: AppBar(
        title: Text('Kawat💤'),
        backgroundColor: const Color.fromARGB(255, 255, 248, 32),
      ),
      body: Padding(
        padding: EdgeInsetsDirectional.all(16),
        child: ListView(
          children: [
            SizedBox(
              height: 50,
            ), // Added spacing to fine-tune vertical position
            TextField(
              controller: C.panjangKawat1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Masukkan panjang kawat1 (cm)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: C.banyakKawat1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Masukkan banyak kawat1',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: C.panjangKawat2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Masukkan panjang kawat2 (cm)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: C.banyakKawat2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Masukkan banyak kawat2',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: C.kasihKawat,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'kasih kawat (per potong )',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                C.hitungKawat();
                C.gift();
              }, // kaya gini biar bisa pake lebih dari satu fungsi
              child: Text('itung'),
            ),
            Obx(
              () => Column(
                children: [
                  Text('panjang kawat-1 : \\${C.totalKawat1.value}cm'),
                  Text('panjang kawat-2  : \\${C.totalKawat2.value}cm'),
                  Text('dari kawat-1 diberi: \\${C.berikannaKawat1.value}cm'),
                  Text('dari kawat-2 diberi : \\${C.berikannaKawat2.value}cm'),
                  Text(
                    'Total panjang kawat yang diberi : \\${C.panjangTotakKawat.value}cm',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
