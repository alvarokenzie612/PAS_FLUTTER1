import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter/controller/list_makanan_controller.dart';
import 'package:pas_flutter/components/textview.dart';
import 'package:pas_flutter/routes.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final makananController = Get.put(ListMakananController());

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      child: Obx(
        () => ListView.builder(
          itemCount: makananController.listMakanan.length,
          itemBuilder: (context, index) {
            final produk = makananController.listMakanan[index];

            return Card(
              color: const Color(0xFF1E1E1E),
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: Color(0xFFD32F2F), width: 1),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(10),
                leading: Image.network(
                  produk.gambar,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.fastfood,
                      color: Colors.white,
                      size: 50,
                    );
                  },
                ),
                title: Padding(
                  padding: const EdgeInsets.only(bottom: 4.0),
                  child: MyTextView(
                    text: produk.nama,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                subtitle: MyTextView(
                  text: "Rp ${produk.harga}",
                  color: Colors.redAccent,
                  fontWeight: FontWeight.w600,
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.redAccent,
                ),
                onTap: () {
                  Get.toNamed(Routes.transaksi, arguments: produk);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
