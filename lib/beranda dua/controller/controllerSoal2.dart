//controlller soal2
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ControllerSoal2 extends GetxController {
  final TextEditingController kotakPulpen = TextEditingController();
  final TextEditingController pulpenDalamKotak = TextEditingController();
  final TextEditingController untukAdik = TextEditingController();
  final TextEditingController untukTeman = TextEditingController();
  var totalPulpen = 0.obs;
  var sisaPulpen1 = 0.obs;
  var sisaPulpen2 = 0.obs;
  var bagi = 0.obs;

    // void hitungTotalPulpen() {
    //   int? a = int.parse(kotakPulpen.text);
    //   int? b = int.parse(pulpenDalamKotak.text);
    //   totalPulpen.value = a! * b!;
    // }

  void satuin() {
    int? a = int.parse(kotakPulpen.text);
    int? b = int.parse(pulpenDalamKotak.text);
    int? c = int.parse(untukAdik.text);
    int? d = int.parse(untukTeman.text);//gatua apa
    totalPulpen.value = a! * b!;
    sisaPulpen1.value = a! * b! - c!;
    sisaPulpen2.value = sisaPulpen1.value ~/ d!;//gatua apa
  }

// void pembagianPulpen() {
//   int? a = int.parse(kotakPulpen.text);
//   int? b = int.parse(pulpenDalamKotak.text);
//   bagi.value = (a! * b!) ~/ 2;
// }
  //   void berikanPadaTeman() {
  //     int? a = int.parse(kotakPulpen.text);
  //     int? b = int.parse(pulpenDalamKotak.text);
  //     int? c = int.parse(untukAdik.text);
  //     int? d = int.parse(untukTeman.text);
  //     sisaPulpen2.value = ((a! * b! )- c!) % d!;
  //   }
}


  // void hitungDistribusiPulpen() {
  //   int a = int.parse(kotakPulpen.text);
  //   int b = int.parse(pulpenDalamKotak.text);
  //   int c = int.parse(untukAdik.text);
  //   int d = int.parse(untukTeman.text);

  //   totalPulpen.value = a * b;
  //   sisaPulpen1.value = totalPulpen.value - c;

  //   // guard against modulo by zero
  //   if (d == 0) {
  //     // if 'd' is zero (or invalid), set sisaPulpen2 to the remaining amount
  //     sisaPulpen2.value = sisaPulpen1.value;
  //   } else {
  //     sisaPulpen2.value = sisaPulpen1.value % d;
  //   }
  // }
// }
