import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'model_benda.dart';
import "controller_benda.dart";
import 'view_keranjang.dart';

class ViewMenu extends StatelessWidget {
  const ViewMenu({super.key});

  @override
  Widget build(BuildContext context) {
    //ambil/mendapatkan argumen?
    dynamic argumentData = Get.arguments;
    String namaItem = argumentData[0];
    double hargaItem = argumentData[1];
    String gambarItem = argumentData[2];

    ControllerBenda ctrlBenda = Get.find();

    // inisialisasi jumlah saat halaman dimuat
    // mereset jumlahItemDibeli setiap kali masuk halaman
    // PENTING: Lakukan ini di luar build method jika menggunakan Obx di widget ini,
    // atau pastikan ini hanya berjalan sekali, tapi untuk kasus ini,
    // menaruhnya di sini saat build method dipanggil kembali bisa menyebabkan reset yang tidak diinginkan.
    // Untuk kode ini, kita biarkan saja dulu sesuai logika Anda.
    ctrlBenda.jumlahItemDipilih.value = 0;

    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Barang"),
        actions: [
          //tombol kerangjang //(sama seperti di HomeMenu)?
          Stack(
            alignment: Alignment.center, // Pusatkan isi Stack
            children: [
              // Posisi Icon Keranjang
              IconButton(
                onPressed: () {
                  Get.to(() => ViewKeranjang());
                },
                icon: Icon(Icons.shopping_cart),
              ),
              // Posisi Badge Jumlah Item
              Positioned(
                right: 5, // Sesuaikan posisi badge agar tidak menutupi ikon
                top: 5,
                child: Obx(
                  () => Text(
                    ctrlBenda.keranjang.length.toString(),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.red, // Beri warna agar terlihat jelas
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 10), // Tambahkan sedikit jarak di kanan
        ],
      ),

      // FIX LAYOUT: Gunakan ListView di 'body' jika kontennya banyak
      body: ListView(
        children: [
          Container(
            margin: EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Image.asset(gambarItem, height: 220)),
                SizedBox(height: 10),
                Text(
                  namaItem,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Rp. ${hargaItem.toStringAsFixed(0)}",
                  style: TextStyle(fontSize: 22, color: Colors.green),
                ),
                SizedBox(height: 20),
                Text("Deskripsi singkat tentang ${namaItem}..."),
              ],
            ),
          ),
        ],
      ),

      // Gunakan floatingActionButton atau bottomNavigationBar/Persistent Footer Buttons
      // untuk layout tombol bawah yang lebih rapi
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20.0),

        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Pengaturan Kuantitas
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Row(
                  mainAxisSize:
                      MainAxisSize.min, // Agar Row tidak selebar layar
                  children: [
                    IconButton(
                      onPressed: ctrlBenda.kurang,
                      icon: Icon(Icons.remove),
                    ),
                    Obx(
                      () => Text(
                        ctrlBenda.jumlahItemDipilih.toString(),
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                    IconButton(
                      onPressed: ctrlBenda.tambah,
                      icon: Icon(Icons.add),
                    ),
                  ],
                ),
              ),

              // Tombol Tambah ke Keranjang
              // Menggunakan Obx di sekitar GestureDetector/Container agar teks "Tambah (X)"
              // otomatis update saat jumlahItemDipilih berubah.
              Obx(
                () => GestureDetector(
                  onTap: () {
                    if (ctrlBenda.jumlahItemDipilih.value < 1) {
                      Get.snackbar(
                        "Error",
                        "Jumlah harus minimal 1.",
                        snackPosition: SnackPosition.TOP,
                      );
                      return;
                    }

                    final tbhKeranjang = Modelbenda(
                      nama: namaItem,
                      harga: hargaItem,
                      gambar: gambarItem,
                      rating: "4.9", // rating dummy
                      jmlItem: ctrlBenda.jumlahItemDipilih.value,
                    );

                    ctrlBenda.addKeranjang(tbhKeranjang);

                    // Reset kuantitas setelah ditambahkan
                    // ctrlBenda.jumlahItemDipilih.value = 1; // Ini akan mereset nilai global di controller

                    // Optional: Kembali ke halaman sebelumnya
                    Get.back();
                  },
                  child: Container(
                    width: 150,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      "Tambah (${ctrlBenda.jumlahItemDipilih.toString()})",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
































