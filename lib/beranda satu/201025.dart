import 'package:flutter/material.dart';
import 'package:get/get.dart';

class input extends GetxController {
  final TextEditingController mixo = TextEditingController();
  final hasil = 0.obs;

  void Submit() {
    int? nilaiMIxo = int.parse(mixo.text);
    hasil.value = nilaiMIxo!;
  }
}

class hariIni extends StatelessWidget {
  const hariIni({super.key});

  @override
  Widget build(BuildContext context) {
    final input ins = Get.put(input());
    return Scaffold(
      appBar: AppBar(title: Text('harii ini hari apa')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: ins.mixo),
            ElevatedButton(
              onPressed: () {
                ins.Submit();
              },
              child: Text('isi'),
            ),
            Obx(() => Text('hasil ${ins.hasil.value}')),
          ],
        ),
      ),
    );
  }
}
