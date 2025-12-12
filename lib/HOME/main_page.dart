//main_page.dart

import 'package:flare/HOME/start_shop.dart';
import 'package:flare/Shop/home_menu.dart';
// import 'package:flare/Shop/mainShop.dart';
import 'package:flutter/material.dart';
import 'beranda_satu.dart';
import 'beranda_dua.dart';
import 'beranda_tiga.dart';
import 'beranda_lima.dart';
import 'beranda_Fshop.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  //variabel untuk melacak tab mana yg sedang aktif
  int _selectedIndex = 0;

  //daftar semua halaman hoie yang akan ditmapilkan
  static final List<Widget> _widgetOptions = <Widget>[
    BerandaSatu(), //indeks0
    BerandaDua(), //indeks1
    BerandaTiga(),
    // StartShop(),//ganti jadi
    HomeMenu(),
    BerandaLima(),
    StartFShop(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index; //diubah ke indeks tab yang dipilih
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Menampilkan widget yang sesuai dengan indeks yang dipilih
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)),
      //navigasi utama
      bottomNavigationBar: BottomNavigationBar(
        //cliprrect
        backgroundColor: Colors.amber,
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda 1'),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: 'Beranda 2',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.skateboarding_rounded),
            label: 'beranda 3',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shop_2_outlined),
            label: 'beranda 4 - Shop',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shop_2_outlined),
            label: 'beranda 5 - noname',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'F - Shop',
          ),
        ],
        currentIndex: _selectedIndex,
        unselectedItemColor: Colors.white,
        selectedItemColor: const Color.fromARGB(255, 0, 0, 0),
        onTap: _onItemTapped,
      ),
    );
  }
}
