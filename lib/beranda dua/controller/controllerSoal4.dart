//cpntroller soal 4
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Controllersoal4 extends GetxController {
  final TextEditingController panjangKawat1 = TextEditingController();
  final TextEditingController banyakKawat1 = TextEditingController();
  final TextEditingController panjangKawat2 = TextEditingController();
  final TextEditingController banyakKawat2 = TextEditingController();
  final TextEditingController kasihKawat = TextEditingController();
  var totalKawat1 = 0.obs;
  var totalKawat2 = 0.obs;
  var berikannaKawat1 = 0.obs;
  var berikannaKawat2 = 0.obs;
  var panjangTotakKawat = 0.obs;

  void hitungKawat() {
    int? a = int.parse(panjangKawat1.text);
    int? b = int.parse(banyakKawat1.text);
    totalKawat1.value = a! * b!;
    int? c = int.parse(panjangKawat2.text);
    int? d = int.parse(banyakKawat2.text);
    totalKawat2.value = c! * d!;
  }

  void gift() {
    int a = int.parse(panjangKawat1.text);
    int b = int.parse(panjangKawat2.text);
    int c = int.parse(kasihKawat.text);
    berikannaKawat1.value = a! * c!;
    berikannaKawat2.value = b! * c!;
    panjangTotakKawat.value = berikannaKawat1.value + berikannaKawat2.value;
  }
}
