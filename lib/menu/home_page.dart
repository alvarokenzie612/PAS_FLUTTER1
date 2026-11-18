import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter/controller/list_makanan_controller.dart';
import 'package:pas_flutter/components/textview.dart';
import 'package:pas_flutter/components/image.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final makananController = Get.put(ListMakananController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Selamat Datang di Toko Makanan Kami',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Silahkan dipilih makanan dan minuman favorit Anda.',
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 250,
            child: Obx(
              () => ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: makananController.listMakanan.length,
                itemBuilder: (context, index) {
                  final produk = makananController.listMakanan[index];
                  return GestureDetector(
                    child: Container(
                      width: 160,
                      margin: EdgeInsets.only(
                        left: index == 0 ? 16 : 8,
                        right: index == makananController.listMakanan.length - 1
                            ? 16
                            : 8,
                      ),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1E1E),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFFD32F2F),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: MyImageView(
                              imageUrl: produk.gambar,
                              width: 100,
                              height: 100,
                            ),
                          ),
                          const SizedBox(height: 10),
                          MyTextView(
                            text: produk.nama,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: Colors.white,
                          ),
                          const SizedBox(height: 2),
                          MyTextView(
                            text: produk.harga,
                            color: Colors.redAccent,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 13,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
