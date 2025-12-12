import 'tipe_model.dart';
import 'package:get/get.dart';

class ListmapController extends GetxController {
  RxList<Tipe> isi = RxList<Tipe>([
    Tipe("Ryan Gosling", 99999, 45, "assets/11ghn.png"),
    Tipe("Ambatron", 99999, 120, "assets/ambatron.png"),
    Tipe("SI Cerdas", 600, 41, "assets/dongo.png"),
    Tipe("unnamed", -99999, 45, "assets/ikyk.png"),
    Tipe("Kucing", 5000, 4, "assets/cat-mewing.png"),
  ]);
}
