import 'package:flutter/material.dart';
import 'package:get/get.dart';

// CONTROLLER
class DagingController extends GetxController {
  late TextEditingController suhuAwalController;
  late TextEditingController kenaikanController;
  late TextEditingController waktuController;

  var hasil = RxnDouble();

  @override
  void onInit() {
    super.onInit();
    suhuAwalController = TextEditingController();
    kenaikanController = TextEditingController();
    waktuController = TextEditingController();
  }

  void hitungSuhu() {
    double? suhu = double.tryParse(suhuAwalController.text);
    double? naik = double.tryParse(kenaikanController.text);
    int? waktu = int.tryParse(waktuController.text);

    if (suhu == null || naik == null || waktu == null) {
      Get.snackbar(
        'Error',
        'Semua kolom harus diisi dengan angka!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.white,
        colorText: Colors.red,
      );
      return;
    }

    int iterasi = waktu ~/ 2; 
    for (int i = 0; i < iterasi; i++) {
      suhu = suhu! + naik;
    }

    hasil.value = suhu;
  }

  @override
  void onClose() {
    suhuAwalController.dispose();
    kenaikanController.dispose();
    waktuController.dispose();
    super.onClose();
  }
}

// HALAMAN UI DAGING BEKU
class Jawaban5 extends StatelessWidget {
  const Jawaban5({super.key});

  @override
  Widget build(BuildContext context) {
    final DagingController c = Get.put(DagingController());

    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EC),
      appBar: AppBar(
        title: const Text(
          'Pemanasan Daging Beku',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF00BFA5),
        elevation: 0,
      ),
      body: SingleChildScrollView( // APA NI???
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  'data:image/jpeg;base64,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',
                  height: 180,
                  width: 250,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 25),

            Card(
              color: const Color(0xFFFFFFFF),
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    TextField(
                      controller: c.suhuAwalController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Suhu awal (°C)',
                        prefixIcon: const Icon(
                          Icons.ac_unit,
                          color: Colors.teal,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: c.kenaikanController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Kenaikan suhu tiap 2 menit (°C)',
                        prefixIcon: const Icon(
                          Icons.local_fire_department,
                          color: Colors.orange,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: c.waktuController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Durasi pemanasan (menit)',
                        prefixIcon: const Icon(
                          Icons.timer,
                          color: Colors.purple,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),

                    ElevatedButton.icon(
                      onPressed: c.hitungSuhu,
                      icon: const Icon(Icons.thermostat, color: Colors.white),
                      label: const Text(
                        'Hitung Suhu Akhir',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF6F00),
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 5,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            Obx(
              () => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFB2DFDB),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Text(
                  c.hasil.value == null
                      ? 'Masukkan data untuk menghitung suhu akhir.'
                      : '🔥 Suhu akhir daging: ${c.hasil.value!.toStringAsFixed(1)}°C',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
     ),
);
}
}