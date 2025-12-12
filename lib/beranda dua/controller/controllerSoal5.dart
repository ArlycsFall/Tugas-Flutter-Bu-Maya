//comtroller soal 5
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Controllersoal5 extends GetxController {
  final TextEditingController suhuAwal = TextEditingController();
  final TextEditingController kenaikan = TextEditingController();
  final TextEditingController waktuN = TextEditingController();
  var hasil = 0.0.obs;
  var tambah = 0.0.obs;
  var suhu = 0.0.obs;
  var waktu = 0.0.obs;

  // var waktu = 0.0.obs;

  void hitungSuhu() {
    double? suhu = double.parse(suhuAwal.text);
    double? naik = double.parse(kenaikan.text);
    double? waktu = double.parse(waktuN.text);

    int iterasi = waktu ~/ 2;
    for (int i = 0; i < iterasi; i++) {
      suhu = suhu! + naik;
    }
    hasil.value = suhu!;
    // int tambah = waktu ~/
  }

  @override
  void onClose() {
    suhuAwal.dispose();
    kenaikan.dispose();
    waktuN.dispose();
    super.onClose();
  }

}
