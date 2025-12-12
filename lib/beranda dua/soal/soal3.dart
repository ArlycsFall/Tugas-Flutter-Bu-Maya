//soal3
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import "package:flare/beranda%20dua/controller/controllerSoal3.dart";

class hewan {
  final String jenis;
  final int kakiPerekor;
  hewan(this.jenis, this.kakiPerekor);
  int hitungjumlahEkor(int jumlahKaki) {
    return jumlahKaki ~/ kakiPerekor;
  }
}

class Soal3 extends StatelessWidget {
  const Soal3({super.key});

  @override
  Widget build(BuildContext context) {
    final ControllerSoal3 C = Get.put(ControllerSoal3());
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          ' NULL(0) ATAU NEGATIF(-1) = CRASH',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontFamily: 'monserrat',
            fontSize: 18,
          ),
        ),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Obx(
              () => DropdownButton<String>(
                value: C.jenisDipilih.value,
                items: C.dataHewam.keys.map((jenis) {
                  return DropdownMenuItem(value: jenis, child: Text(jenis));
                }).toList(),
                onChanged: (val) => C.jenisDipilih.value = val!,
              ),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Masukkan jumlah kaki'),
              keyboardType: TextInputType.number,
              onChanged: (val) => C.jumlahKakiInput.value = val,
            ),
            ElevatedButton(
              onPressed: () => C.hitungEkor(),
              child: Text('Hitung'),
            ),
            Obx(
              () => Column(
                children: [
                  Text(
                    'proses penjumlahan = ${C.jumlahKakiInput.value}-kaki / berkaki-${C.dataHewam[C.jenisDipilih.value]!}',
                  ),
                  Text(
                    'Jumlah hewan berkaki-${C.dataHewam[C.jenisDipilih.value]!} = ${C.banyakEkor.value} ekor',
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
