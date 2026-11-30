import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pasflutterapp/controller/detailmakanan_controller.dart';

class DetailMakananPage extends StatelessWidget {
  DetailMakananPage({super.key});

  final controller = Get.put(DetailMakananController());

  String rupiah(double angka) {
    return "Rp ${angka.toStringAsFixed(0)}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(controller.makanan.namaMakanan)),
      body: Container(
        margin: EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.network(
                  controller.makanan.gambarMakanan,
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => SizedBox(
                    width: 200,
                    height: 200,
                    child: Icon(Icons.fastfood, size: 64),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                controller.makanan.namaMakanan,
                style: TextStyle(fontSize: 24),
              ),
              SizedBox(height: 8),
              Text(
                "Rp ${controller.makanan.hargaMakanan}",
                style: TextStyle(fontSize: 18),
              ),
              SizedBox(height: 16),
              Text("Deskripsi:", style: TextStyle(fontSize: 16)),
              Text(
                controller.makanan.deskripsiMakanan,
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 16),
              Text(
                'Pilihan: ${controller.makanan.namaMakanan} (Rp ${controller.makanan.hargaMakanan})',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: controller.qtyController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Jumlah Makanan',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  int qty = int.tryParse(controller.qtyController.text) ?? 0;
                  controller.calculatePembayaran(qty);
                },
                child: const Text('Bayar'),
              ),
              const SizedBox(height: 24),
              const Divider(),
              const Text(
                'Rincian Pembayaran:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Obx(
                () => Text(
                  'Subtotal: ${rupiah(controller.subtotal.value)}',
                ),
              ),
              Obx(
                () => Text(
                  'PPN (5%): ${rupiah(controller.banyakPPN.value)}',
                ),
              ),
              const Divider(),
              Obx(
                () => Text(
                  'Total Bayar: ${rupiah(controller.grandTotal.value)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
