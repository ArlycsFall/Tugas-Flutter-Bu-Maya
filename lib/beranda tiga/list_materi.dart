import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/listmap_controller.dart'; // Import Controller [cite: 305]

class ListMateri extends StatelessWidget {
  const ListMateri({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi dan temukan Controller [cite: 311, 317]
    final ListmapController lmc = Get.put(ListmapController());

    return Scaffold(
      appBar: AppBar(
        title: Text("List"), // App bar [cite: 314]
      ),
      body: Container(
        padding: EdgeInsets.all(10), // Padding [cite: 318]
        child: Obx(
          // Widget Obx akan otomatis rebuild jika lmc.namaListBuat berubah [cite: 319]
          () => ListView.builder(
            // Membangun daftar item [cite: 354]
            shrinkWrap: true,
            itemCount: lmc.namaListBuat.length, // Jumlah item dari Controller [cite: 356]
            itemBuilder: (context, index) {
              return ListTile(
                // Menampilkan setiap item dalam ListTile [cite: 361]
                leading: Icon(Icons.apple), // Ikon [cite: 362]
                title: Text(
                  lmc.namaListBuat.value[index],
                ), // Nama item dari list [cite: 363]
              );
            },
          ),
        ),
      ),
    );
  }
}
