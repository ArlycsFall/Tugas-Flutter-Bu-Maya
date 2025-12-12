//controller soal1

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Controller131025 extends GetxController {
  final TextEditingController tAwal = TextEditingController();
  final TextEditingController tJual = TextEditingController();
  final TextEditingController tBeli = TextEditingController();
  // int? hasilT;
  var hasilT = 0.obs;
  // var hasilK= 0.obs;

  // void tambah() {
  //   final a = int.tryParse(tAwal.text.trim()) ?? 0;
  //   final b = double.tryParse(tJual.text.trim()) ?? 0;
  //   hasilT.value = a + b;
  // }

  // void tambah() {
  //   double? a = double.parse(tAwal.text);
  //   double? b = double.parse(tJual.text);

  //   hasilT.value = a! + b!;
  // }

  void total() {
    int? a = int.parse(tAwal.text);
    int? b = int.parse(tJual.text);
    int? c = int.parse(tBeli.text);
    hasilT.value = a! - b! + c!;
  }

  // void total() {
  //   final a = double.tryParse(tAwal.text.trim()) ?? 0.0;
  //   final b = double.tryParse(tJual.text.trim()) ?? 0.0;
  //   final c = double.tryParse(tBeli.text.trim()) ?? 0.0;
  //   hasilT.value = a - b + c;
  // }
}
