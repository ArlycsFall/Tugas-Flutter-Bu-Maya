import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Soal1 extends StatefulWidget {
  const Soal1({super.key});

  @override
  State<Soal1> createState() => _Soal1State();
}

class _Soal1State extends State<Soal1> {
  final TextEditingController _awal =
      TextEditingController(); //untuk mengambil input dari user yang kemudian di simpan di variabel _hasil
  final TextEditingController _jual = TextEditingController();
  final TextEditingController _beli = TextEditingController();
  int? _hasil;

  void _hitung() {
    final awal =
        int.tryParse(_awal.text) ??
        0; // tryparse: mengubah input teks menjadi integer, ?? 0 jika gagal maka nilainya akan menjadi nol
    final jual = int.tryParse(_jual.text) ?? 0;
    final beli = int.tryParse(_beli.text) ?? 0;
    setState(() {
      _hasil = awal - jual + beli;
    });
  }

  @override
  void dispose() {
    _awal
        .dispose(); //dispose untuk membersihkan sumber daya yang digunakan ketika widget dihapus dari pohon widget
    _jual.dispose();
    _beli.dispose();
    super
        .dispose(); //super.dispose harus selalu disimpan di bagian akhir bila memnggunakna fungsi dispose
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kalkulator Telur')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _awal,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Telur Awal',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _jual,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Telur Dijual',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _beli,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Telur Dibeli',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _hitung, child: const Text('Hitung')),
            const SizedBox(height: 20),
            Text(
              _hasil == null
                  ? 'Jumlah telur saat ini: -'
                  : 'Jumlah telur saat ini: $_hasil butir',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
