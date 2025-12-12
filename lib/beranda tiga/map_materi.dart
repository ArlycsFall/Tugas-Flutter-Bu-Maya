import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/listmap_controller.dart'; // Import Controller [cite: 70]

class MapMateri extends StatelessWidget {
  const MapMateri({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi dan temukan Controller [cite: 90]
    final ListmapController lmc = Get.put(ListmapController());

    return Scaffold(
      appBar: AppBar(title: Text("Map")), // App bar [cite: 91]
      body: Container(
        padding: EdgeInsets.all(10), // Padding [cite: 93]
        child: ListView.builder(
          // Membangun daftar item [cite: 94]
          shrinkWrap: true,
          itemCount: lmc.alfabet.length, // Jumlah item dari Map [cite: 96]
          itemBuilder: (context, index) {
            // Mengambil setiap entri (pasangan Key-Value) dari Map [cite: 100, 101]
            MapEntry listMatpelEntry = lmc.alfabet.entries.elementAt(index);

            return ListTile(
              title: Text(
                listMatpelEntry.key,
              ), // Key (misal: 'A', 'B') [cite: 105]
              trailing: Text(
                listMatpelEntry.value,
              ), // Value (misal: 'Alpha', 'Bravo') [cite: 107]
            );
          },
        ),
      ),
    );
  }
}
