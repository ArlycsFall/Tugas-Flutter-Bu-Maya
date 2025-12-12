//soal5
import 'package:flare/beranda%20dua/controller/controllerSoal5.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Soal5 extends StatelessWidget {
  const Soal5({super.key});

  @override
  Widget build(BuildContext context) {
    final Controllersoal5 C = Get.put(Controllersoal5());
    return Scaffold(
      appBar: AppBar(title: Text('Soal - 5'), backgroundColor: Colors.blue),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: C.suhuAwal,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'masukkan suhu awal (°C)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: C.kenaikan,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'kenaikan Suhu Setiap 2 Menit (°C)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: C.waktuN,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Durasi pemanasan(dalam menit)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => C.hitungSuhu(),
              child: Text('Itung'),
            ),
            Obx(
              () => Column(
                children: [
                  Text('Suhu awal : ${C.suhuAwal.value.text} °C'),
                  Text(
                    'Kenaikan suhu setiap 2 menit : ${C.kenaikan.value.text} °C',
                  ),
                  Text('Durasi pemanasan : ${C.waktuN.value.text} menit'),
                  Text('Hasil akhir suhu : ${C.hasil.value} °C'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
