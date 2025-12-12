// import 'package:flare/Shop/mainShop.dart';
import 'package:flare/Fshop/view_keranjang.dart';
import 'package:flutter/material.dart';
import 'menu_benda_auto_scroll.dart';

class Navbarfshop extends StatefulWidget {
  const Navbarfshop({super.key});

  @override
  State<Navbarfshop> createState() => _NavbarfshopState();
}

class _NavbarfshopState extends State<Navbarfshop> {
  //variabel untuk melacak tab mana yg sedang aktif
  int _selectedIndex = 0;

  //daftar semua halaman hoie yang akan ditmapilkan
  static final List<Widget> _widgetOptions = <Widget>[
    MenuBendaAutoScroll(),
    ViewKeranjang(),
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
            icon: Icon(Icons.shopping_cart),
            label: 'Home',
          ),
        ],
        currentIndex: _selectedIndex,
        unselectedItemColor: Colors.white,
        selectedItemColor: const Color.fromARGB(255, 110, 110, 110),
        onTap: _onItemTapped,
      ),
    );
  }
}
