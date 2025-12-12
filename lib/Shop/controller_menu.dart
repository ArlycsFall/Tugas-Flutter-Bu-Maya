import 'package:get/get.dart';
import 'model_menu.dart';

class ControllerMenu extends GetxController {
  RxList<ModelMenu> menuMakanan = RxList<ModelMenu>([
    ModelMenu("Wooting 60HE+", 500000, "assets/11ghn.png", "4.9", 1),
    ModelMenu("Risoles", 2500, "assets/ambatron.png", "4.9", 1),
    ModelMenu("Clutch GM08", 250000, "assets/cat-mewing.png", "4.9", 1),
    ModelMenu("Flydigi Apex 5", 200000, "assets/free.png", "4.9", 1),
    ModelMenu("Sop Iga", 25000, "assets/dongo.png", "4.9", 1),
    ModelMenu("Opor Ayam", 15000, "assets/ikyk.png", "4.9", 1),
  ]);

  var keranjang = <ModelMenu>[].obs;
  var jumlah = 0.obs;

  void kurang() {
    if (jumlah.value <= 0) {
      jumlah.value = 0;
    } else {
      jumlah.value--;
    }
  }

  void tambah() {
    jumlah.value++;
  }

  void tmbhKeranjang(ModelMenu items) {
    keranjang.add(items);
    print(keranjang);
  }

  void hapusKeranjang(int index) {
    keranjang.removeAt(index);
  }

  double get totalHarga {
    return keranjang.fold(0.0, (accumulator, currentItem) {
      return accumulator + (currentItem.harga! * currentItem.jmlItem!);
    });
  }
}
