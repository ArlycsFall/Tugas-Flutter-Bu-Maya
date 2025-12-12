import 'package:flare/Shop/home_menu.dart';
import 'package:flare/Shop/home_shop.dart';
import 'package:flutter/material.dart';
// import 'package:get/get.dart';

class MainShop extends StatefulWidget {
  const MainShop({super.key});

  @override
  State<MainShop> createState() => _MainShopState();
}

class _MainShopState extends State<MainShop> {
  //variabel untuk melacak tab mana yg sedang aktif
  int _selectedIndex = 0;

  //daftar semua halaman hoie yang akan ditmapilkan
  static final List<Widget> _widgetOptions = <Widget>[
    // BerandaSatu(), //indeks0
    // BerandaDua(), //indeks1
    HomeMenu(),
    HomeShop(),

    // BerandaTiga(),
    // StartShop(),
    // BerandaLima(),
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
            icon: Icon(Icons.manage_accounts_sharp),
            label: 'Beranda 2',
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

// import 'package:flare/Shop/home_menu.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class MainShop extends StatefulWidget {
//   const MainShop({super.key});

//   @override
//   State<MainShop> createState() => _MainShopState();
// }

// class _MainShopState extends State<MainShop> {
//   //variabel untuk melacak tab mana yg sedang aktif
//   int _selectedIndex = 0;

//   //daftar semua halaman hoie yang akan ditmapilkan
//   static final List<Widget> _widgetOptions = <Widget>[
//     // BerandaSatu(), //indeks0
//     // BerandaDua(), //indeks1
//     HomeShop(),
//     HomeShop(),
//     // BerandaTiga(),
//     // StartShop(),
//     // BerandaLima(),
//   ];

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index; //diubah ke indeks tab yang dipilih
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       //Menampilkan widget yang sesuai dengan indeks yang dipilih
//       body: Center(child: _widgetOptions.elementAt(_selectedIndex)),
//       //navigasi utama
//       bottomNavigationBar: BottomNavigationBar(
//         //cliprrect
//         backgroundColor: Colors.amber,
//         type: BottomNavigationBarType.fixed,
//         items: const <BottomNavigationBarItem>[
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda 1'),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.manage_accounts_sharp),
//             label: 'Beranda 1',
//           ),
//         ],
//         currentIndex: _selectedIndex,
//         unselectedItemColor: Colors.white,
//         selectedItemColor: const Color.fromARGB(255, 0, 0, 0),
//         onTap: _onItemTapped,
//       ),
//     );
//   }
// }
