import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller_menu.dart';
import 'view_keranjang.dart';
import 'view_menu.dart';

class HomeMenu extends StatelessWidget {
  ControllerMenu controllerMenu = Get.put(ControllerMenu());

  @override
  Widget build(BuildContext context) {
    ControllerMenu cm = Get.find();
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu),
        title: Center(child: Text("Menu Utama")),
        actions: [
          Stack(
            children: [
              Positioned(
                left: 19,
                top: -6,
                child: Obx(
                  () => Text(
                    cm.keranjang.length.toString(),
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Positioned(
                child: IconButton(
                  onPressed: () {
                    Get.to(() => ViewKeranjang());
                  },
                  icon: Icon(Icons.shopping_cart),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Container(
        margin: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            pertama(context),
            SizedBox(height: 20),
            Kedua(),
            SizedBox(height: 20),
            Text("Menu Makanan Nusantara"),
            SizedBox(height: 20),
            Ketiga(),
            SizedBox(height: 20),
            Text("Menu Favorit"),
            SizedBox(height: 20),
            Keempat(),
          ],
        ),
      ),
    );
  }

  Widget pertama(BuildContext context) => Container(
    height: 200,
    width: MediaQuery.of(context).size.width,
    padding: EdgeInsets.all(30),
    decoration: BoxDecoration(
      color: Color.fromARGB(255, 123, 125, 150),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Get 32% Promo",
              style: TextStyle(fontSize: 28, color: Colors.white),
            ),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(5),
              height: 60,
              width: 130,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Color.fromARGB(255, 96, 98, 120),
              ),
              child: Center(
                child: Text(
                  "Tukarkan ->",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
        SizedBox(width: 500),
        Image.asset(" ", width: 190, height: 190),
      ],
    ),
  );
  
  Widget Kedua() => TextField(
    decoration: InputDecoration(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(30)),
      ),
    ),
  );

  Widget Ketiga() => Expanded(
    child: ListView.builder(
      shrinkWrap: true,
      scrollDirection: Axis.horizontal,
      itemCount: controllerMenu.menuMakanan.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            Get.to(
              () => ViewMenu(),
              arguments: [
                controllerMenu.menuMakanan[index].nama!,
                controllerMenu.menuMakanan[index].harga!,
                controllerMenu.menuMakanan[index].pic!,
                controllerMenu.menuMakanan[index].rating!,
              ],
            );
          },
          child: Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  controllerMenu.menuMakanan[index].pic!,
                  width: 200,
                  height: 130,
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(controllerMenu.menuMakanan[index].nama!),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: 0,
                    bottom: 8,
                    left: 8,
                    right: 8,
                  ),
                  child: Row(
                    children: [
                      Text(
                        "Rp. ${controllerMenu.menuMakanan[index].harga!.toString()}",
                      ),
                      SizedBox(width: 60),
                      Text(controllerMenu.menuMakanan[index].rating!),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );

  Widget Keempat() => Container(
    height: 110,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      color: Color.fromARGB(255, 123, 125, 150),
    ),
    child: Padding(
      padding: const EdgeInsets.all(10.0),
      child: ListTile(
        leading: Image.asset("assets/cat-mewing.png", height: 150),
        title: Text(
          controllerMenu.menuMakanan[5].nama!,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          controllerMenu.menuMakanan[5].harga!.toString(),
          style: TextStyle(color: Colors.white),
        ),
        trailing: Icon(Icons.favorite, color: Colors.redAccent),
      ),
    ),
  );
}
