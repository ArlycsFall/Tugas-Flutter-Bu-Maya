import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'lismap_controller.dart';

class ListModel extends StatelessWidget {
  const ListModel({super.key});

  @override
  Widget build(BuildContext context) {
    ListmapController C = Get.put(ListmapController());
    return Scaffold(
      appBar: AppBar(title: Text('LIST DATA')),
      body: ListView.builder(
        itemCount: C.isi.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              radius: 35,
              backgroundColor: const Color.fromARGB(0, 255, 24, 24),
              backgroundImage: AssetImage(C.isi[index].foto!),
            ),
            title: Text(C.isi[index].nama!),
            subtitle: Text("Aura ${C.isi[index].aura.toString()}"),
            trailing: Text("Umur ${C.isi[index].umur.toString()}"),
          );
        },
      ),
    );
  }
}
