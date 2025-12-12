// [File: tugas101125.dart]

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/controller101125.dart';

class Tugas101125 extends StatelessWidget {
  const Tugas101125({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController HC = Get.put(HomeController());

    return Scaffold(
      appBar: AppBar(title: Text('Tugas List & Map')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView( // listView untuk menampilkan daftar item, daftar item tersebut bisa di scroll
          children: [
            Text(
              'Daftar Siswa (LIST)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            // Input untuk menambah siswa
            TextField(
              controller: HC.AddNamaSiswa, //
              decoration: InputDecoration(
                labelText: 'Masukkan Nama Siswa',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),

            // Tombol untuk memanggil fungsi addSiswa
            ElevatedButton(
              onPressed: () {
                HC.addSiswa(HC.AddNamaSiswa.text);
              },
              child: Text('Tambah Siswa'),
            ),
            SizedBox(height: 20),

            Obx(
              () => ListView.builder(
                shrinkWrap: true, //me
                physics:
                    NeverScrollableScrollPhysics(), // Biar tidak bisa di-scroll
                itemCount: HC.SiswaName.length, // Jumlah item dari list
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(HC.SiswaName[index]),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        // Memanggil fungsi untuk mengapus nama siswa 
                        HC.removeSiswa(index);
                      },
                    ),
                  );
                },
              ),
            ),

            Divider(height: 40, thickness: 2), // garis pemsiah antara Fungsi list dan Map

            Text(
              'Daftar Matpel (MAP)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            // Input untuk menambah matpel
            // Kita pakai controller AddValue yang sudah ada
            TextField(
              controller: HC.AddValue,
              decoration: InputDecoration(
                labelText: 'Masukkan Nama Matpel',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),

            // Tombol untuk memanggil fungsi addMatpel
            ElevatedButton(
              onPressed: () {
                HC.addMatpel(HC.AddValue.text);
                HC.AddValue.text = ''; // Kosongkan lagi setelah ditambah
              },
              child: Text('Tambah Matpel'),
            ),
            SizedBox(height: 20),

            // TV (Obx) untuk menampilkan daftar matpel (Map)
            Obx(
              () => ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: HC.listMatpel.length, // Jumlah item dari map
                itemBuilder: (context, index) {
                  // Mengambil Key dan Value dari Map
                  String key = HC.listMatpel.keys.elementAt(index);
                  String value = HC.listMatpel.values.elementAt(index);

                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(key), // Tampilkan Key (angkanya)
                    ),
                    title: Text(value), // Tampilkan Value (nama matpelnya)
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
