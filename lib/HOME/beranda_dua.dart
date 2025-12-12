//beranda dua.dart

import 'package:flare/beranda%20dua/soal/13-10-25.dart';
import 'package:flare/beranda%20dua/soal/Soal4.dart';
import 'package:flare/beranda%20dua/soal/soal2.dart';
import 'package:flare/beranda%20dua/soal/soal3.dart';
import 'package:flare/beranda%20dua/soal/soal5.dart';
import 'package:flare/beranda%20dua/soal5lintang.dart';
import '../beranda dua/soal1.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BerandaDua extends StatelessWidget {
  const BerandaDua({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('bernada 2'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Ini adalah bernada 2', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.to(() => const Soal1());
              },
              child: const Text('Ke soal 1(nggak ush diliat)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Get.to(() => const TUGAS1());
              },
              child: const Text('Ke Tugas1'),
            ),
            // const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Get.to(() => const Soal2());
              },
              child: const Text('Ke Tugas 2'),
            ),
            ElevatedButton(
              onPressed: () {
                Get.to(() => const Soal3());
              },
              child: const Text('Ke Tugas 3'),
            ),
            ElevatedButton(
              onPressed: () {
                Get.to(() => const Soal4());
              },
              child: const Text('Ke Tugas 4'),
            ),
            ElevatedButton(
              onPressed: () {
                Get.to(() => const Soal5());
              },
              child: const Text('Ke Tugas 5'),
            ),
            ElevatedButton(
              onPressed: () {
                Get.to(() => const Jawaban5());
              },
              child: RichText(
                text: TextSpan(
                  style: DefaultTextStyle.of(context).style,
                  children: [
                    TextSpan(
                      text: 'ke Jawaban 5 (Lintang) ',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: 'error',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.redAccent,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
