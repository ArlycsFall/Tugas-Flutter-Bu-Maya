//controller soal 3
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ControllerSoal3 extends GetxController {
  var jenisDipilih = 'Hewan berkaki empat'.obs;
  var jumlahKakiInput = ''.obs;
  var banyakEkor = 0.obs;

  final Map<String, int> dataHewam = {
    'Hewan berkaki empat': 4,
    'Hewan berkaki dua': 2,
  };

  void hitungEkor() {
    int? a = int.parse(jumlahKakiInput.value);
    int? b = dataHewam[jenisDipilih.value];
    banyakEkor.value = a! ~/ b!;
  }
}
