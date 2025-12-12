import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller_benda.dart';

class ViewKeranjang extends StatelessWidget {
  const ViewKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    // FIX KRITIS: Wajib menggunakan Get.find() karena ControllerMenu sudah dibuat di HomeMenu (halaman sebelumnya)
    //get.find() Digunakan untuk mencari dan mengambil instance yang sudah ada, get.find() akan bisa dipakai setelah get.put dijalankan
    ControllerBenda CtrlBenda = Get.find();

    return Scaffold(
      appBar: AppBar(title: Text("Keranjang")),

      //fix layouta?
      body:SafeArea(
        bottom: true,
        child: 
       Column(
        children: [
          //pake expanded biat bdsa di clear
          Expanded(
            child: Obx(() {
              if (CtrlBenda.keranjang.isEmpty) {
                return Center(
                  child: Text(
                    "Tidak ada apa-apa disini, pergi berbelanja",
                    style: TextStyle(fontSize: 18, color: Colors.blueGrey),
                  ),
                );
              }

              return ListView.builder(
                itemCount: CtrlBenda.keranjang.length,
                itemBuilder: (context, index) {
                  final item = CtrlBenda.keranjang[index];

                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: ListTile(
                      leading: Image.asset(item.gambar!),
                      title: Text(item.nama!),
                      subtitle: Text(
                        "Rp. ${item.harga!.toStringAsFixed(0)} x ${item.jmlItem} Pcs",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      trailing: IconButton(
                        onPressed: () {
                          CtrlBenda.hapusKeranjang(index);
                        },
                        icon: Icon(Icons.delete, color: Colors.red),
                      ),
                    ),
                  );
                },
              );
            }),
          ),

          //total harga dibagain bawah tidak menggunakan spacer
          Container(
            height: 100,
            width: double.infinity,
            color: Color.fromARGB(255, 96, 98, 120),
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                //menggunakan .value dikareanakaan ctrlBenrada adlaha RxDouble
                () => Text("Rp. ${CtrlBenda.totalHarga.value.toStringAsFixed(0)}",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),)
              )

              ],
            ),
          ),
        ],
      ),
      ),
    );
  }
}
