import 'package:flutter/material.dart';
import 'package:get/get.dart';

class con extends GetxController {
  var nama = TextEditingController(); //ini event controller untuk menyimpan data dari inputan textfield
  var abcd = ''.obs;
  void tampilkanNama() {
    Get.snackbar(nama.text, 'nama anda');
    abcd.value = nama.text;
  }
}

class Kelasctrl extends StatelessWidget {
  const Kelasctrl({super.key});

  @override
  Widget build(BuildContext context) {
    final con c = Get.put(con());

    return Scaffold(
      appBar: AppBar(title: const Text('KelasCtrl')),
      body: Container(
        color: const Color.fromARGB(255, 107, 141, 153),
        child: Center(
          child: Column(
            children: [
              Text(
                'Ini adalah halaman KelasCtrl',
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
              //  ElevatedButton(
              //   onPressed: () => Get.to(
              //     () => KelasCtrl(),
              //     transition: Transition.leftToRight,
              //     duration: 1000.milliseconds,
              //   ),
              //   child: Text('Go to Kelas 2'),
              // ),
              TextField(controller: c.nama),
              ElevatedButton(
                onPressed: c.tampilkanNama,
                child: Text('tampilkan nama'),
              ),
              Obx(() => Text('Output : ${c.abcd}')),
            ],
          ),
        ),
      ),
    );
  }
}
