// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'dart:async'; // WAJIB: Untuk menggunakan Timer
// // Diasumsikan file-file ini sudah ada
// import 'controller_benda.dart';
// import 'view_keranjang.dart';
// import 'view_menu.dart';
// import 'model_benda.dart';

// class MenuBendaAutoScroll extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     // Gunakan Get.put() hanya sekali di sini. Jika sudah ada di Get.find()
//     // gunakan Get.find(). Namun, Get.put() aman untuk memastikan instance ada.
//     ControllerBenda ctrlBenda = Get.put(ControllerBenda());

//     // Memastikan tata letak aman dari notch/system bar di bawah
//     return Scaffold(
//       appBar: AppBar(
//         leading: Icon(Icons.menu),
//         title: Center(child: Text("Menu Utama")),
//         actions: [
//           Stack(
//             children: [
//               // Badge jumlah keranjang
//               Positioned(
//                 left: 19,
//                 top: -6,
//                 child: Obx(
//                   () => Text(
//                     ctrlBenda.keranjang.length.toString(),
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.redAccent,
//                     ),
//                   ),
//                 ),
//               ),
//               // Tombol Keranjang
//               Positioned(
//                 child: IconButton(
//                   onPressed: () {
//                     Get.to(() => ViewKeranjang());
//                   },
//                   icon: Icon(Icons.shopping_cart),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),

//       body: SafeArea(
//         // Menggunakan SafeArea agar tidak menembus tombol HP
//         child: SingleChildScrollView(
//           child: Container(
//             margin: EdgeInsets.all(20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Banner Diskon (Anda bisa menambahkan versi auto-scroll di sini)
//                 // Placeholder
//                 Container(
//                   height: 100,
//                   decoration: BoxDecoration(
//                     color: Colors.orange,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Center(
//                     child: Text(
//                       "Banner Diskon (Akan Dibuat Auto-Scroll)",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 20),

//                 // Widget Daftar Menu (Sushi Belt)
//                 Text(
//                   "Rekomendasi Menu",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(height: 10),
//                 DaftarMenuAutoScroll(ctrlBenda: ctrlBenda),

//                 // Placeholder untuk widget lain
//                 SizedBox(height: 30),
//                 Text(
//                   "Item Lainnya",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(height: 100),
//                 // ...
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // =========================================================
// // WIDGET DENGAN LOGIKA PAGEVIEW INFINITE LOOP (0, 1, 2, 3, 0, 1, 2, 3...)
// // =========================================================

// class DaftarMenuAutoScroll extends StatefulWidget {
//   final ControllerBenda ctrlBenda;

//   const DaftarMenuAutoScroll({required this.ctrlBenda, super.key});

//   @override
//   State<DaftarMenuAutoScroll> createState() => _DaftarMenuAutoScrollState();
// }

// class _DaftarMenuAutoScrollState extends State<DaftarMenuAutoScroll> {
//   // Gunakan PageController untuk mengontrol pergeseran halaman
//   late PageController _pageController;
//   late Timer _timer;

//   final int _scrollDurationSeconds =
//       1; // Durasi jeda sebelum pergeseran otomatis

//   @override
//   void initState() {
//     super.initState();
//     // Gunakan PageController
//     // viewportFraction: 0.4 memastikan lebih dari satu kartu terlihat
//     _pageController = PageController(initialPage: 1, viewportFraction: 0.4);

//     _timer = Timer.periodic(Duration(seconds: _scrollDurationSeconds), (
//       Timer timer,
//     ) {
//       if (!mounted || widget.ctrlBenda.dataBenda.isEmpty) return;

//       // Ambil indeks halaman saat ini (integer)
//       int currentPageIndex = _pageController.page!.toInt();

//       // Animasi maju ke indeks berikutnya (indeks PageController terus bertambah)
//       _pageController.animateToPage(
//         currentPageIndex + 1,
//         duration: Duration(milliseconds: 600),
//         curve: Curves.linear,
//       );
//     });
//   }

//   @override
//   void dispose() {
//     // WAJIB: Hentikan timer dan controller saat widget dihapus
//     _timer.cancel();
//     _pageController.dispose();
//     super.dispose();
//   }

//   // Implementasi UI
//   @override
//   Widget build(BuildContext context) {
//     // Jumlah item data yang sebenarnya
//     final totalItems = widget.ctrlBenda.dataBenda.length;

//     return Container(
//       height: 150,
//       // PageView.builder digunakan untuk efek pergeseran per halaman (satu per satu)
//       child: PageView.builder(
//         controller: _pageController, // Gunakan PageController
//         scrollDirection: Axis.horizontal,
//         // Item count diatur sangat besar untuk ilusi looping tak terbatas
//         itemCount: totalItems * 1000,
//         itemBuilder: (context, index) {
//           // Operator Modulo (%) untuk memutar data:
//           // Index internal (0, 1, 2, 3, 4, 5...) diconversi ke index data (0, 1, 2, 3, 0, 1, 2, 3...)
//           final actualIndex = index % totalItems;
//           final item = widget.ctrlBenda.dataBenda[actualIndex];

//           return GestureDetector(
//             onTap: () {
//               // Navigasi ke halaman detail saat item diklik
//               Get.to(
//                 () => ViewMenu(),
//                 arguments: [
//                   item.nama,
//                   item.harga,
//                   item.gambar,
//                   item.rating, // ARGUMEN 'A' YANG BERLEBIH TELAH DIHAPUS
//                 ],
//               );
//             },
//             child: Card(
//               margin: EdgeInsets.symmetric(horizontal: 5),
//               child: Container(
//                 // Lebar diatur oleh viewportFraction di PageController
//                 child: Column(
//                   children: [
//                     Image.asset(item.gambar!, height: 100),
//                     Padding(
//                       padding: const EdgeInsets.only(top: 4.0),
//                       child: Text(
//                         item.nama!,
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

//dayemn?
import 'dart:nativewrappers/_internal/vm/lib/ffi_allocation_patch.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async'; // WAJIB: Untuk menggunakan Timer
// Diasumsikan file-file ini sudah ada
import 'controller_benda.dart';
import 'view_keranjang.dart';
import 'view_menu.dart';
import 'model_benda.dart';

class MenuBendaAutoScroll extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Gunakan Get.put() hanya sekali di sini. Jika sudah ada di Get.find()
    // gunakan Get.find(). Namun, Get.put() aman untuk memastikan instance ada.
    ControllerBenda ctrlBenda = Get.put(ControllerBenda());

    // Memastikan tata letak aman dari notch/system bar di bawah
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu),
        title: Center(child: Text("Menu Utama")),
        actions: [
          Stack(
            children: [
              // Badge jumlah keranjang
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
              // Tombol Keranjang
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

      body: SafeArea(
        // Menggunakan SafeArea agar tidak menembus tombol HP
        child: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Banner Diskon (Anda bisa menambahkan versi auto-scroll di sini)
                // Placeholder
                Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      "Banner Diskon (Akan Dibuat Auto-Scroll)\ndsds",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // Widget Daftar Menu (Sushi Belt)
                Text(
                  "Rekomendasi Menu",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                DaftarMenuAutoScroll(ctrlBenda: ctrlBenda),

                // Placeholder untuk widget lain
                SizedBox(height: 30),
                Text(
                  "Item Lainnya",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 100),
                // ...
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =========================================================
// WIDGET DENGAN LOGIKA SUSHI CONVEYOR BELT (CONTINUOUS SCROLL)
// =========================================================

class DaftarMenuAutoScroll extends StatefulWidget {
  final ControllerBenda ctrlBenda;

  const DaftarMenuAutoScroll({required this.ctrlBenda, super.key});

  @override
  State<DaftarMenuAutoScroll> createState() => _DaftarMenuAutoScrollState();
}

class _DaftarMenuAutoScrollState extends State<DaftarMenuAutoScroll> {
  // GANTI: PageController menjadi ScrollController
  late ScrollController _scrollController;
  late Timer _timer;

  // Asumsi: Lebar Card (150) + Padding/Margin (misal 10) = 160.0
  final double _cardScrollAmount = 400.0;
  final int _scrollDurationSeconds = 1; // Durasi pergeseran otomatis

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();

    _timer = Timer.periodic(Duration(seconds: _scrollDurationSeconds), (
      Timer timer,
    ) {
      if (!mounted || widget.ctrlBenda.dataBenda.isEmpty) return;

      // Ambil posisi scroll saat ini dan batas maksimal scroll
      double currentOffset = _scrollController.offset;
      double maxScroll = _scrollController.position.maxScrollExtent;

      // Cek apakah list sudah mencapai batas akhir scroll
      if (maxScroll > 0 && currentOffset >= maxScroll) {
        // LOMPAT kembali ke posisi 0 secara instan
        // Ini menciptakan "kedipan" loop yang sangat cepat
        _scrollController.jumpTo(0.0);
        // Reset currentOffset agar animasi dimulai dari 0
        currentOffset = 0.0;
      }

      // Animasi maju sebesar lebar satu kartu
      _scrollController.animateTo(
        currentOffset + _cardScrollAmount,
        duration: Duration(milliseconds: 5000),
        curve: Curves.linear,
      );
    });
  }

  @override
  void dispose() {
    // WAJIB: Hentikan timer dan controller saat widget dihapus
    _timer.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  // Implementasi UI
  @override
  Widget build(BuildContext context) {
    final totalItems = widget.ctrlBenda.dataBenda.length;
    return Container(
      height: 150,
      // GANTI: PageView.builder menjadi ListView.builder
      child: ListView.builder(
        controller: _scrollController, // Gunakan ScrollController
        scrollDirection: Axis.horizontal,
        // Item count adalah jumlah data sebenarnya.
        itemCount: widget.ctrlBenda.dataBenda.length,
        itemBuilder: (context, index) {
          final item = widget.ctrlBenda.dataBenda[index];

          return GestureDetector(
            onTap: () {
              // Navigasi ke halaman detail saat item diklik
              Get.to(
                () => ViewMenu(),
                arguments: [
                  item.nama,
                  item.harga,
                  item.gambar, // Diasumsikan 'gambar' adalah properti yang benar
                  item.rating, // Diasumsikan 'rating' ada di ModelBenda
                ],
              );
            },
            child: Card(
              margin: EdgeInsets.symmetric(horizontal: 5),
              child: Container(
                width: 150, // WAJIB: Tetapkan lebar kartu konsisten
                child: Column(
                  children: [
                    Image.asset(item.gambar!, height: 100),
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        item.nama!,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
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
