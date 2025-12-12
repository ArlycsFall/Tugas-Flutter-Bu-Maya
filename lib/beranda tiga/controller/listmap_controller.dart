import 'package:get/get.dart'; // Import GetX [cite: 158]

class ListmapController extends GetxController { // Mendefinisikan Controller [cite: 160]

  // Data List reaktif (Observable List)
  var namaListBuat = ["mangga", "jeruk", "apel", "sirsak", "melon", "jambu", "semangka"].obs; // [cite: 162]

  // Data Map
  Map<String, String> alfabet = {
    'A': 'Alpha',
    'B': 'Bravo', 
    'C': 'Carlie', // Perhatikan, ada typo di dokumen: 'Carlie' [cite: 165, 167, 168]
    'D': 'Delta', 
    'E': 'Siera' // Perhatikan, ada typo di dokumen: 'Siera' [cite: 171]
  };
} 