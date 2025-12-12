import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flare/beranda%20satu/kelasCtrl.dart';

class Kelas2 extends StatelessWidget {
  const Kelas2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kelas 2')),
      body: Container(
        color: Colors.green,
        child: Center(
          child: Column(
            children: [
              Text(
                'Ini adalah halaman Kelas 2',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),

              ElevatedButton(
                onPressed: () {
                  Get.bottomSheet(
                    Container(
                      height: 500,
                      width: double.infinity,
                      color: Colors.amber,
                      child: Center(
                        child: Text(
                          'ini bottomet shit',
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ),
                  );
                },
                child: Text('Bottom Shit'),
              ),
              ElevatedButton(
                onPressed: () {
                  Get.snackbar(
                    'P',
                    'abcdefg',
                    // snackPosition: SnackPosition.BOTTOM,
                    // backgroundColor: Colors.amber,
                    colorText: Colors.black,
                  );
                },
                child: Text('Snackbar'),
              ),
              ElevatedButton(
                onPressed: () {
                  Get.dialog(
                    AlertDialog(
                      title: Text('ini dialoag'),
                      content: Text('ini content dialog'),
                      actions: [
                        TextButton(
                          onPressed: () => Get.back(),
                          child: Text('Tutup'),
                        ),
                      ],
                    ),
                  );
                },
                child: Text('Dialog'),
              ),
              ElevatedButton(
                onPressed: () => Get.to(
                  () => Kelasctrl(),
                  transition: Transition.leftToRight,
                  duration: 1000.milliseconds,
                ),
                child: Text('Go to KelasCtrl'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
