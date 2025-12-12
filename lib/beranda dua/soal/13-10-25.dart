//soal1

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flare/beranda%20dua/controller/controller131025.dart';

class TUGAS1 extends StatelessWidget {
  const TUGAS1({super.key});

  @override
  Widget build(BuildContext context) {
    final C = Get.put(Controller131025());

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: const Text('T-t-t-t-tugas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: C.tAwal,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Nilai awal Telir',
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: C.tJual,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Telir djual',
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: C.tBeli,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Telur dibeli',
              ),
            ),
            ElevatedButton(
              onPressed: () {
                C.total();
              },
              child: Text('Hitung'),
            ),
            Obx(
              () => Column(
                children: [
                  Text('nilai awal : ${C.tAwal.value.text}'),
                  Text('jual telur : ${C.tJual.value.text}'),
                  Text('beli telur : ${C.tBeli.value.text}'),
                  Text(
                    'total telur ${C.tAwal.value.text} - ${C.tJual.value.text} +  ${C.tBeli.value.text} = ${C.hasilT.value}',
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
