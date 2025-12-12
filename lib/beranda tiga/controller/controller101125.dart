import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {

  // Controllers untuk input teks
  TextEditingController editkelas = TextEditingController(); // [cite: 253]
  TextEditingController AddNamaSiswa = TextEditingController(); // [cite: 254]
  TextEditingController Addkey = TextEditingController(); // [cite: 255]
  TextEditingController AddValue = TextEditingController(); // [cite: 256, 257]

  // State Reaktif
  RxBool isOpen = RxBool(true); // [cite: 260]
  RxInt count = RxInt(0); // [cite: 262]
  RxInt countMap = RxInt(0); // [cite: 264]
  RxList<String> SiswaName = RxList<String>([]); // 
  RxMap<String, String> listMatpel = RxMap<String, String>({}); // 
  var newNmKelas = ''.obs; // [cite: 271]

  // // Update Nama Kelas
  // void updateKelasName (String value) { // [cite: 274]
  //   newNmKelas.value = value; // [cite: 276]
  //   print(newNmKelas.value); // [cite: 278]
  // }

  // // Menambah Siswa
  // void TambahSiswa() { // [cite: 283]
  //   if (isOpen.value == true) { // [cite: 285]
  //     count.value++; // [cite: 287]
  //     if (count.value >= 38) { // [cite: 289]
  //       isOpen.value = false; // [cite: 291]
  //     }
  //   }
  // }

  // // Mengurangi Siswa
  // void KurangiSiswa() { // [cite: 303]
  //   if (isOpen.value == true) { // [cite: 304]
  //     if (count.value < 1) { // [cite: 305]
  //       Get.snackbar('Total', 'Jumlah siswa tidak boleh nol'); // [cite: 306]
  //     } else {
  //       count.value--; // [cite: 310]
  //     }
  //   }
  // }
  
  // // Mengatur status is Open
  // void setIsOpen (bool open) { // [cite: 318]
  //   isOpen (open); // [cite: 320]
  // }

  // Menambahkan Siswa ke List
  void addSiswa (String nama) { // [cite: 332]
    SiswaName.add(nama); // [cite: 332]
    AddNamaSiswa.text = ''; // [cite: 338]
    print (SiswaName.value); // [cite: 340]
  }

  // Menghapus Siswa dari List
  void removeSiswa (int index) { // [cite: 345]
    SiswaName.removeAt(index); // [cite: 347]
  }

  // Menambahkan Mata Pelajaran ke Map
  void addMatpel (String jnsMatpel) { // [cite: 352]
    countMap++; // [cite: 354]
    var indexMap = countMap.toString(); // [cite: 357]
    listMatpel [indexMap] = jnsMatpel; // [cite: 359]
    print(listMatpel.value); // [cite: 361]
  }
}