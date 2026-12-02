import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pas_flutter/controller/transaksi_controller.dart';
import 'package:pas_flutter/components/textview.dart';
import 'package:pas_flutter/components/textfield.dart';
import 'package:pas_flutter/components/button.dart';

class TransaksiPage extends StatelessWidget {
  TransaksiPage({super.key});

  final controller = Get.put(TransaksiController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("Transaksi Pembelian"),
        backgroundColor: const Color(0xFFD32F2F),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                controller.makanan.gambar,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.fastfood,
                    color: Colors.white,
                    size: 100,
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            MyTextView(
              text: controller.makanan.nama,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            const SizedBox(height: 8),
            MyTextView(
              text: "Rp ${controller.makanan.harga}",
              fontSize: 20,
              color: Colors.redAccent,
              fontWeight: FontWeight.w600,
            ),
            const SizedBox(height: 12),
            MyTextView(
              text: controller.makanan.deskripsi,
              fontSize: 15,
              color: Colors.white70,
            ),
            const SizedBox(height: 20),
            MyTextField(
              txtController: controller.txtJumlah,
              myHint: "Jumlah Makanan",
              textColor: Colors.white,
              radius: 8,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: MyButton(
                label: "Bayar",
                onPressed: () {
                  controller.bayar();
                },
              ),
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFD32F2F), width: 1),
              ),
              child: Obx(
                () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyTextView(
                      text: "Subtotal: Rp ${controller.subtotal.value}",
                      fontSize: 16,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 8),
                    MyTextView(
                      text: "PPN (5%): Rp ${controller.pajak.value}",
                      fontSize: 16,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 8),
                    MyTextView(
                      text: "Total Bayar: Rp ${controller.total.value}",
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.redAccent,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
