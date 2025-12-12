import 'package:flutter/material.dart';
import 'package:flare/beranda%20satu/kelas2.dart';
import 'package:get/get.dart';

class Latihan extends GetxController {
  final telur1 = TextEditingController();
  final telur2 = TextEditingController();
  final hasil = 0.obs;

  void hitung() {
    hasil.value = int.parse(telur1.text) - int.parse(telur2.text);
  }
}

class Kelas1 extends StatelessWidget {
  const Kelas1({super.key});

 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kelas 1')),
      body: Container(
        color: Colors.blue,
        child: Center(
          child: Column(
            children: [
              Text(
                'Ini adalah halaman Kelas 1',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
              ElevatedButton(
                onPressed: () => Get.to(
                  () => Kelas2(),
                  transition: Transition.leftToRight,
                  duration: 1000.milliseconds,
                ),
                child: Text('Go to Kelas 2'),
                
              ),
            ],
          ),
        ),
      ),
    );
  }
}
