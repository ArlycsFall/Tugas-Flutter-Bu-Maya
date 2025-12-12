class Modelbenda {
  String? nama;
  double? harga;
  String? gambar;
  String? rating; //nanti ganti logika ratingnya biar kayak apk umum
  int jmlItem; //jaminan jumlah item yang selalu ada

  //contructor
  Modelbenda({
    this.nama,
    this.harga,
    this.gambar,
    this.rating,
    this.jmlItem = 1, //default value
  });

  Modelbenda copyWith({ //biar nanti 
  String? nama,
  double? harga,
  String? gambar,
  String? rating,
  int? jmlItem, //jaminan jumlah item yang selalu ada
  })  { 
    return Modelbenda(
      nama: nama ?? this.nama,
      harga: harga ?? this.harga,
      gambar: gambar ?? this.gambar,
      rating: rating ?? this.rating,
      jmlItem: jmlItem ?? this.jmlItem,
    );
  }
}
