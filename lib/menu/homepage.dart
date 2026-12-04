import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pasflutterapp/controller/makanancontroller.dart';
import 'package:pasflutterapp/routes.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  final controller = Get.put(MakananController());

  String rupiah(double angka) {
    return "Rp ${angka.toStringAsFixed(0)}";
  }

  void showkonfirmasipesanan(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Obx(() {
          if (controller.keranjang.isEmpty) {
            return const Center(
              child: Text("Keranjang masih kosong"),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text(
                  "Konfirmasi Pesanan",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const Divider(),

                // Daftar Makanan di Keranjang
                Expanded(
                  child: ListView.builder(
                    itemCount: controller.keranjang.length,
                    itemBuilder: (context, i) {
                      final item = controller.keranjang[i];
                      final harga =
                          double.tryParse(item.hargaMakanan.replaceAll('.', '')) ??
                          0.0;
                      return Dismissible(
                        key: UniqueKey(),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (direction) {
                          controller.hapuskeranjang(i);
                        },
                        child: ListTile(
                          title: Text(item.namaMakanan),
                          subtitle: Text(rupiah(harga)),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => controller.hapuskeranjang(i),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const Divider(),

                // Rincian Pembayaran
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Subtotal"),
                    Text(rupiah(controller.subtotal)),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Diskon (10%)"),
                    Text(
                      "- ${rupiah(controller.diskon)}",
                      style: const TextStyle(color: Colors.red),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("PPN (11%)"),
                    Text(
                      "+ ${rupiah(controller.ppn)}",
                      style: const TextStyle(color: Colors.orange),
                    ),
                  ],
                ),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total Bayar",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      rupiah(controller.totalAkhir),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Tombol Konfirmasi
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.back();
                      controller.konfirmasikeranjang();
                      Get.snackbar("Sukses", "Pesanan berhasil dikonfirmasi!");
                    },
                    child: const Text("Konfirmasi Pesanan"),
                  ),
                ),
              ],
            ),
          );
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu Makanan"),
        centerTitle: true,
        actions: [
          Obx(
            () => Badge(
              label: Text("${controller.keranjang.length}"),
              isLabelVisible: controller.keranjang.isNotEmpty,
              child: IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () => showkonfirmasipesanan(context),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        margin: EdgeInsets.all(10),
        child: Obx(
          () => ListView.builder(
            itemCount: controller.listMakanan.length,
            itemBuilder: (context, index) {
              final makanan = controller.listMakanan[index];
              return InkWell(
                onTap: () {
                  Get.toNamed(Routes.detail_makanan, arguments: makanan);
                },
                child: Card(
                  elevation: 5,
                  child: SizedBox(
                    width: 500,
                    child: Container(
                      margin: EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.network(
                            makanan.gambarMakanan,
                            width: 200,
                            height: 200,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                SizedBox(
                                  width: 200,
                                  height: 200,
                                  child: Icon(Icons.fastfood, size: 64),
                                ),
                          ),
                          SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      makanan.namaMakanan,
                                      style: TextStyle(fontSize: 20),
                                    ),
                                    Text(
                                      "Rp ${makanan.hargaMakanan}",
                                      style: TextStyle(fontSize: 14),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add_shopping_cart),
                                onPressed: () {
                                  controller.tambahKeranjang(makanan);
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
