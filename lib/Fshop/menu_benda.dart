import 'package:flare/Fshop/controller_benda.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller_benda.dart';
import 'view_keranjang.dart';
import 'view_menu.dart';
import 'model_benda.dart'; // Pastikan ModelMenu diimpor


class MenuBenda extends StatelessWidget {
  // FIX KRITIS: Gunakan Get.put() HANYA SEKALI di sini
  // ControllerMenu controllerMenu = Get.put(ControllerMenu()); // Pindahkan ke build
  
  @override
  Widget build(BuildContext context) {
    // Inisialisasi controller di awal build
    ControllerBenda ctrlBenda = Get.put(ControllerBenda()); 
    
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
                    ctrlBenda.keranjang.length.toString(),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.redAccent,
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
      
      // FIX LAYOUT: Gunakan SingleChildScrollView untuk mencegah overflow
      body: SingleChildScrollView( 
        child: Container(
          margin: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ... Widget Anda yang lain (pertama, kedua, keempat) ...
              
              // Widget untuk menampilkan daftar menu (diperbaiki agar stabil)
              Text("Rekomendasi Menu", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              WidgetDaftarMenu(ctrlBenda: ctrlBenda), 
              
              // ... Widget Anda yang lain ...
            ],
          ),
        ),
      ),
    );
  }
}

// Widget terpisah untuk daftar menu agar lebih rapi, menggantikan Widget Ketiga()
class WidgetDaftarMenu extends StatelessWidget {
  final ControllerBenda ctrlBenda;
  
  const WidgetDaftarMenu({required this.ctrlBenda, super.key});

  @override
  Widget build(BuildContext context) {
    // FIX LAYOUT: Beri Container ini tinggi yang pasti agar layout tidak error.
    // Jika tidak menggunakan Expanded, Column/ListView harus punya batas tinggi.
    return Container(
      height: 350, // Tinggi yang cukup untuk scroll
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: ctrlBenda.dataBenda.length,
        itemBuilder: (context, index) {
          final item = ctrlBenda.dataBenda[index];
          return GestureDetector(
            onTap: () {
              // Kirim data item ke ViewMenu
              Get.to(
                () => ViewMenu(),
                arguments: [item.nama, item.harga, item.gambar, item.rating],
              );
            },
            child: Card(
              // ... UI item card Anda yang sudah ada ...
              child: Container(
                width: 150,
                child: Column(
                  children: [
                    Image.asset(item.gambar!, height: 100),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(item.nama!, style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    Text("Rp. ${item.harga!.toStringAsFixed(0)}"),
                    // ... detail lain ...
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}