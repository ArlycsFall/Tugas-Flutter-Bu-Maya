import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'HOME/main_page.dart';

import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const GetMaterialApp(
      debugShowCheckedModeBanner: false,
      // Jadikan MainPage sebagai home
      home: MainPage(),
    );
  }
}

//Dalam Flutter, "this" adalah kata kunci yang merujuk pada instans (objek) dari kelas yang sedang berjalan saat ini. Fungsinya adalah untuk mengakses anggota dari objek tersebut, seperti variabel, properti, atau metode, di dalam konteks kelas itu sendiri. `

//Contohnya, jika kamu memiliki variabel instance bernama "name" di dalam kelas, kamu bisa mengaksesnya menggunakan "this.name" untuk membedakannya dari variabel lokal atau parameter dengan nama yang sama.
//final artinya: "variabel hanya boleh diberi nilai sekali" (single-assignment). Setelah diberi nilai, kamu tidak bisa men-assign ulang variabel itu.

//late final berarti: nilai akan di-set satu kali, tapi penetapan tersebut dilakukan nanti (bukan di tempat deklarasi). Setelah diberi nilai, tidak bisa diubah.

//~/ adalah operator pembagian bilangan bulat (integer division) di Dart. Operator ini membagi dua angka dan mengembalikan hasilnya sebagai bilangan bulat dengan membuang bagian desimalnya. Contohnya, 7 ~/ 3 akan menghasilkan 2, karena 7 dibagi

//tambahin keyboatd dismiss behavior di semua textfield, di smeua halaman
//atau auto hide keyboard