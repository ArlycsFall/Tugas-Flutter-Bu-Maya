import 'package:flare/Fshop/model_benda.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ControllerBenda extends GetxController {
  //data menu satatis
  RxList<Modelbenda> dataBenda = RxList<Modelbenda>([
    Modelbenda(
      nama: "Wooting 60HE+",
      harga: 500000,
      gambar: "assets/11ghn.png",
      rating: "4.9",
      jmlItem: 1,
    ),
    Modelbenda(
      nama: "Risoles",
      harga: 2500,
      gambar: "assets/ambatron.png",
      rating: "4.9",
      jmlItem: 1,
    ),
    Modelbenda(
      nama: "Clutch GM08",
      harga: 250000,
      gambar: "assets/cat-mewing.png",
      rating: "4.9",
      jmlItem: 1,
    ),
    Modelbenda(
      nama: "Flydigi Apex 5",
      harga: 200000,
      gambar: "assets/free.png",
      rating: "4.9",
      jmlItem: 1,
    ),
    Modelbenda(
      nama: "Sop Iga",
      harga: 25000,
      gambar: "assets/dongo.png",
      rating: "4.9",
      jmlItem: 1,
    ),
    Modelbenda(
      nama: "Opor Ayam",
      harga: 15000,
      gambar: "assets/ikyk.png",
      rating: "4.9",
      jmlItem: 1,
    ),
  ]);
  //akhir data menu statis

  //state/keadaan kerarankajg
  var keranjang = <Modelbenda>[].obs;
  var jumlahItemDipilih = 1
      .obs; // satu enjadi nilai default agar pengguna bisa langsung memasukan barang ke keranjang
  //akhir state/keadaan keranjang

  //perhitungan data - total harga
  //.fold(): Ini adalah metode bawaan Dart untuk Iterable (seperti List). Fungsinya adalah untuk menggabungkan (aggregate) semua elemen dalam list menjadi satu nilai tunggal.
  RxDouble get totalHarga => keranjang.fold(0.0.obs, (sum, item) {
    //sum.value adalah RxDouble, kita perlu mengakses .value
    sum.value += (item.harga ?? 0) * item.jmlItem;
    return sum;
  });

  //akhir perhitungan data - total harga

  //fungsi kuantitas di detail view
  void kurang() {
    if (jumlahItemDipilih > 1) {
      jumlahItemDipilih.value--;
    }
  }

  void tambah() {
    jumlahItemDipilih.value++;
  }
  //akhir fungsi kuantitas

  //logika keranjang
  void addKeranjang(Modelbenda newItem) {
    int index = keranjang.indexWhere((item) => item.nama == newItem.nama);
    if (index != -1) {
      //jika index bukan -1(tidak ada) maka sudah ada keranjang dengan barang yang sama
      keranjang[index] = keranjang[index].copyWith(
        jmlItem:
            keranjang[index].jmlItem +
            newItem
                .jmlItem, //Mengambil jumlah lama (keranjang[index].jmlItem) => Menambahkan jumlah baru (newItem.jmlItem) => Menyimpan total jumlah yang baru.
      );

      keranjang.refresh();
    } else {
      // bila m=blm ada keranjang dengan barang yang sama, tamabahkan item baru
      keranjang.add(newItem);
    }
    //pop up inforamasi
    Get.snackbar(
      "keranjang",
      "${newItem.nama} telah ditambahkan sebanyak ${newItem.jmlItem}x",
      snackPosition: SnackPosition.TOP,
    );
  }

  void hapusKeranjang(int index) {
    keranjang.removeAt(index);
    Get.snackbar(
      "Keranjang",
      "berhasil dihapus",
      snackPosition: SnackPosition.TOP,
    );
  }

  //akhir pop up inforamasi

  RxList<Map<String, dynamic>> bannerList = RxList<Map<String, dynamic>>([
  {"Title": "Menu Baru AmbaSol", "color": Colors.greenAccent},
  {"Title": "Diskon 50% untuk pembelian dengan ukuran yang 50% lebih", "color": Colors.red},
  {"Title": "Upgrade ke Premium", "color": Colors.blue},

  ]);
}
