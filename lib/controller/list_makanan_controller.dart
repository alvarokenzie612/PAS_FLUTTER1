import 'package:pas_flutter/models/makanan_model.dart';
import 'package:get/get.dart';

class ListMakananController extends GetxController {
  var listMakanan = <MakananModel>[
    MakananModel(
      id: 1,
      nama: "Nasi Goreng Special",
      harga: "Rp 25.000",
      deskripsi: "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk.",
      gambar: "",
    ),
    MakananModel(
      id: 2,
      nama: "Ayam Bakar Madu",
      harga: "Rp 30.000",
      deskripsi: "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.",
      gambar: "",
    ),
    MakananModel(
      id: 3,
      nama: "Sate Ayam Madura",
      harga: "Rp 28.000",
      deskripsi: "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.",
      gambar: "",
    ),
    MakananModel(
      id: 4,
      nama: "Mie Ayam Bakso",
      harga: "Rp 20.000",
      deskripsi: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.",
      gambar: "",
    ),
    MakananModel(
      id: 5,
      nama: "Es Teh Manis Jumbo",
      harga: "Rp 8.000",
      deskripsi:
          "Minuman teh melati segar dengan gula asli dan es batu kristal.",
      gambar: "",
    ),
  ].obs;

  void reload() {
    listMakanan.refresh();
  }
}
