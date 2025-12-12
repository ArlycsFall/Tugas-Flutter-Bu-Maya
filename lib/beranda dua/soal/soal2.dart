//soal2
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import "package:flare/beranda%20dua/controller/controllerSoal2.dart";

class Soal2 extends StatelessWidget {
  const Soal2({super.key});

  @override
  Widget build(BuildContext context) {
    final ControllerSoal2 C = Get.put(ControllerSoal2());
    return Scaffold(
      appBar: AppBar(title: const Text('Soal 2'), backgroundColor: Colors.teal),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: C.kotakPulpen,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'banyak kemasan pulpen',
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: C.pulpenDalamKotak,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'banyak pulpen dalam kemasan',
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: C.untukAdik,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Berikan (banyak pulpen) pada Adik',
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: C.untukTeman,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText:
                    'Berikan (jumlah pulepn yang ingin diberikan) Kepada Teman',
              ),
            ),

            ElevatedButton(
              onPressed: () {
                C.satuin();
                // C.hitungDistribusiPulpen();
                // C.berikanPadaAdik();
                // C.hitungTotalPulpen();
                // C.pembagianPulpen();
                // C.berikanPadaTeman();
              },
              child: Text('hitung'),
            ),
            Obx(
              () => Column(
                children: [
                  // Text('Banyak kotak Pulepn : ${C.kotakPulpen.value.text}'),
                  // Text(
                  //   'Banyak pulpen dalam kotak : ${C.pulpenDalamKotak.value.text}',
                  // ),
                  // Text('Pulpen untuk adik : ${C.untukAdik.value.text}'),
                  // Text('Pulpen untuk teman : ${C.untukTeman.value.text}'),
                  Text(
                    'total pulpen = (${C.kotakPulpen.value.text}) kali (${C.pulpenDalamKotak.value.text}) = ${C.totalPulpen.value}',
                  ),
                  Text('Berikan (${C.untukAdik.value.text}) pulpen pada adik'),
                  Text(
                    'sisa pulpen setelah diberikan pada adik: ${C.sisaPulpen1.value}',
                  ),
                  Text('berikan pada [${C.untukTeman.value.text}] teman'),
                  Text(
                    'puelpen yang diberikan pada unggal teman: ${C.sisaPulpen2.value}',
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
