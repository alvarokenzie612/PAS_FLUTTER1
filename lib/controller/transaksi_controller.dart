import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter/models/makanan_model.dart';
import 'package:pas_flutter/models/transaksi_model.dart';

class TransaksiController extends GetxController {
  late MakananModel makanan;
  TextEditingController txtJumlah = TextEditingController();

  var subtotal = 0.0.obs;
  var pajak = 0.0.obs;
  var total = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    makanan = Get.arguments as MakananModel;
  }

  void bayar() {
    int jumlah = int.tryParse(txtJumlah.text) ?? 0;
    TransaksiModel hasil = TransaksiModel.hitung(makanan.harga, jumlah);
    subtotal.value = hasil.subtotal;
    pajak.value = hasil.pajak;
    total.value = hasil.total;
  }
}
