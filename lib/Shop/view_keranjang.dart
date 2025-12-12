import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller_menu.dart';
import 'home_menu.dart';

class ViewKeranjang extends StatelessWidget {
  const ViewKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    ControllerMenu cm = Get.find();

    return Scaffold(
      appBar: AppBar(
        title: Text("Keranjang"),
        actions: [
          IconButton(
            onPressed: () {
              Get.to(() => HomeMenu());
            },
            icon: Icon(Icons.home),
          ),
        ],
      ),

      body: Column(
        children: [
          Obx(
            () => ListView.builder(
              shrinkWrap: true,
              itemCount: cm.keranjang.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: Image.asset(cm.keranjang[index].pic!),
                    title: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Text(cm.keranjang[index].nama!),
                    ),
                    subtitle: Row(
                      children: [
                        Text(cm.keranjang[index].harga!.toString()),
                        SizedBox(width: 20),
                        Text("x ${cm.keranjang[index].jmlItem} Pcs"),
                      ],
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        cm.hapusKeranjang(index);
                      },
                      icon: Icon(Icons.delete),
                    ),
                  ),
                );
              },
            ),
          ),

          Spacer(),

          Container(
            height: 200,
            width: MediaQuery.of(context).size.width,
            color: Color.fromARGB(255, 96, 98, 120),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Text(
                    "Total Harga",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Obx(
                    () => Text(
                      "Rp. ${cm.totalHarga}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}