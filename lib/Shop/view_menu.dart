import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'model_menu.dart';
import "controller_menu.dart";
import 'view_keranjang.dart';

class ViewMenu extends StatelessWidget {
  const ViewMenu({super.key});

  @override
  Widget build(BuildContext context) {
    dynamic argumentData = Get.arguments;
    ControllerMenu cm = Get.put(ControllerMenu());

    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Menu"),
        actions: [
          Stack(
            children: [
              Positioned(
                left: 19,
                top: -6,
                child: Obx(
                  () => Text(
                    cm.keranjang.length.toString(),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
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
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Image.asset(argumentData[2], height: 250)),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amberAccent),
                    SizedBox(width: 5),
                    Text(argumentData[3]),
                  ],
                ),
                SizedBox(height: 15),
                Text(
                  argumentData[0],
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 15),
                Text(
                  "Lorem Ipsum is simply dummy text of "
                  "the printing and typesetting industry."
                  " Lorem Ipsum has been the industry's standard "
                  " dummy text ever since the 1500s, when an unknown"
                  " printer took a galley of type and scrambled it to "
                  " make a type specimen book. It has survived not only "
                  " five centuries, but also the leap into electronic typesetting, "
                  " remaining essentially unchanged. It was popularised in the 1960s"
                  " remaining essentially unchanged. It was popularised in the 1960s",
                  textAlign: TextAlign.justify,
                  style: TextStyle(wordSpacing: 2, height: 2),
                ),
              ],
            ),
          ),

          Expanded(
            child: Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 96, 98, 120),
              ),
              child: Padding(
                padding: const EdgeInsets.all(35.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Rp. ${argumentData[1].toString()}",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                cm.tambah();
                              },
                              child: Container(
                                width: 20,
                                decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 110, 111, 121),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Center(
                                  child: Text(
                                    "+",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Obx(
                              () => Text(
                                cm.jumlah.value.toString(),
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            GestureDetector(
                              onTap: () {
                                cm.kurang();
                              },
                              child: Container(
                                width: 30,
                                decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 110, 111, 121),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Center(
                                  child: Text(
                                    "-",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    Spacer(),

                    GestureDetector(
                      onTap: () {
                        final tbhKeranjang = ModelMenu(
                          argumentData[0],   // nama
                          argumentData[1],   // harga
                          argumentData[2],   // pic
                          "1",               // rating dummy
                          cm.jumlah.value,   // jumlah
                        );
                        cm.tmbhKeranjang(tbhKeranjang);
                        cm.jumlah.value = 0;
                      },
                      child: Container(
                        width: 200,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Color.fromARGB(255, 110, 111, 121),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Icon(
                          Icons.shopping_cart_checkout,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}