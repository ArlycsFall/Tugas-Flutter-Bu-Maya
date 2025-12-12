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
                  height: 160,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 110, 110, 110),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Selamat Datang DI Fshop",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Masih dalam Tahap Pengembangan",
                          style: TextStyle(fontSize: 10, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  //belum ada fungsinya btw
                  decoration: InputDecoration(
                    hintText: "Cari Menu Favoritmu",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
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
                SizedBox(height: 40),
                Text(
                  "Item Lainnya",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                // ...
                Container(
                  height: 180,

                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 110, 110, 110),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: ListTile(
                      leading: Image.asset(
                        "assets/cat-mewing.png",
                        height: 150,
                      ),
                      title: Text(
                        ctrlBenda.dataBenda[5].nama!,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        ctrlBenda.dataBenda[5].harga!.toString(),
                        style: TextStyle(color: Colors.white),
                      ),
                      trailing: Icon(Icons.favorite, color: Colors.redAccent),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =========================================================
// WIDGET DENGAN LOGIKA PAGEVIEW INFINITE LOOP (0, 1, 2, 3, 0, 1, 2, 3...)
// =========================================================

class DaftarMenuAutoScroll extends StatefulWidget {
  final ControllerBenda ctrlBenda;

  const DaftarMenuAutoScroll({required this.ctrlBenda, super.key});

  @override
  State<DaftarMenuAutoScroll> createState() => _DaftarMenuAutoScrollState();
}

class _DaftarMenuAutoScrollState extends State<DaftarMenuAutoScroll> {
  // Gunakan PageController untuk mengontrol pergeseran halaman
  late PageController _pageController;
  late Timer _timer;

  final int _scrollDelay = 3000; // Jeda 3 detik
  final int _scrollAnimationDuration = 2000; // Animasi 3 detik

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 1, viewportFraction: 0.6);

    _timer = Timer.periodic(Duration(milliseconds: _scrollDelay), (
      Timer timer,
    ) {
      if (!mounted || widget.ctrlBenda.dataBenda.isEmpty) return;

      int currentPageIndex = _pageController.page!.toInt();

      _pageController.animateToPage(
        currentPageIndex + 2,
        duration: Duration(milliseconds: _scrollAnimationDuration),
        curve: Curves.linear, // Curves.linear hanya efektif jika durasinya pas
      );
    });
  }

  // final int _scrollDurationSeconds = 1000; // Durasi jeda sebelum pergeseran otomatis

  // @override
  // void initState() {
  //   super.initState();
  //   // Gunakan PageController
  //   // viewportFraction: 0.4 memastikan lebih dari satu kartu terlihat
  //   _pageController = PageController(initialPage: 1, viewportFraction: 0.4);

  //   _timer = Timer.periodic(Duration(milliseconds: _scrollDurationSeconds), (
  //     Timer timer,
  //   ) {
  //     if (!mounted || widget.ctrlBenda.dataBenda.isEmpty) return;

  //     // Ambil indeks halaman saat ini (integer)
  //     int currentPageIndex = _pageController.page!.toInt();

  //     // Animasi maju ke indeks berikutnya (indeks PageController terus bertambah)
  //     _pageController.animateToPage(
  //       currentPageIndex + 2,
  //       duration: Duration(milliseconds: 3000),
  //       curve: Curves.linear,
  //     );
  //   });
  // }

  @override
  void dispose() {
    // WAJIB: Hentikan timer dan controller saat widget dihapus
    _timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  // Implementasi UI
  @override
  Widget build(BuildContext context) {
    // Jumlah item data yang sebenarnya
    final totalItems = widget.ctrlBenda.dataBenda.length;

    return Container(
      height: 200,
      // PageView.builder digunakan untuk efek pergeseran per halaman (satu per satu)
      child: PageView.builder(
        controller: _pageController, // Gunakan PageController
        scrollDirection: Axis.horizontal,
        // Item count diatur sangat besar untuk ilusi looping tak terbatas
        itemCount: totalItems * 1000,
        itemBuilder: (context, index) {
          // Operator Modulo (%) untuk memutar data:
          // Index internal (0, 1, 2, 3, 4, 5...) diconversi ke index data (0, 1, 2, 3, 0, 1, 2, 3...)
          final actualIndex = index % totalItems;
          final item = widget.ctrlBenda.dataBenda[actualIndex];

          return GestureDetector(
            onTap: () {
              // Navigasi ke halaman detail saat item diklik
              Get.to(
                () => ViewMenu(),
                arguments: [
                  item.nama,
                  item.harga,
                  item.gambar,
                  item.rating, // ARGUMEN 'A' YANG BERLEBIH TELAH DIHAPUS
                ],
              );
            },
            child: Card(
              color: Colors.amber,
              margin: EdgeInsets.symmetric(horizontal: 5),
              child: Container(
                // Lebar diatur oleh viewportFraction di PageController
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(item.gambar!, height: 100),
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        item.nama!,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Text(
                      "Rp. ${item.harga!.toStringAsFixed(0)}",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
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
