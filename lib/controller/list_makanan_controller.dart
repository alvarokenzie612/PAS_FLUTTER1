import 'package:pas_flutter/models/makanan_model.dart';
import 'package:get/get.dart';

class ListMakananController extends GetxController {
  var listMakanan = <MakananModel>[
    MakananModel(
      id: 1,
      nama: "Nasi Goreng Spesial",
      harga: 25000,
      deskripsi: "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk.",
      gambar:
          "https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=400",
    ),
    MakananModel(
      id: 2,
      nama: "Ayam Bakar Madu",
      harga: 30000,
      deskripsi: "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.",
      gambar:
          "https://images.unsplash.com/photo-1598515214211-89d3c73ae83b?w=400",
    ),
    MakananModel(
      id: 3,
      nama: "Sate Ayam Madura",
      harga: 28000,
      deskripsi: "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.",
      gambar:
          "https://images.unsplash.com/photo-1529563021893-cc83c992d75d?w=400",
    ),
    MakananModel(
      id: 4,
      nama: "Mie Ayam Bakso",
      harga: 20000,
      deskripsi: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.",
      gambar:
          "https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=400",
    ),
    MakananModel(
      id: 5,
      nama: "Es Teh Manis Jumbo",
      harga: 8000,
      deskripsi:
          "Minuman teh melati segar dengan gula asli dan es batu kristal.",
      gambar: "https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=400",
    ),
  ].obs;

  void reload() {
    listMakanan.refresh();
  }
}
