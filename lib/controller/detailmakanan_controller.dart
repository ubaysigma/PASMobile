import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pasflutterapp/models/makananmodel.dart';

class DetailMakananController extends GetxController {
  late MakananModel makanan;
  final TextEditingController qtyController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    makanan = Get.arguments as MakananModel;
  }

  @override
  void onClose() {
    qtyController.dispose();
    super.onClose();
  }

  double get hargaSatuan =>
      double.tryParse(makanan.hargaMakanan.replaceAll('.', '')) ?? 0.0;

  var quantity = 0.obs;
  var subtotal = 0.0.obs;
  var banyakPPN = 0.0.obs;
  var grandTotal = 0.0.obs;

  bool calculatePembayaran(int qty) {
    if (qty <= 0) {
      quantity.value = 0;
      subtotal.value = 0.0;
      banyakPPN.value = 0.0;
      grandTotal.value = 0.0;
      Get.snackbar("Peringatan", "Masukkan jumlah makanan minimal 1");
      return false;
    }

    quantity.value = qty;
    subtotal.value = hargaSatuan * qty;
    banyakPPN.value = subtotal.value * 0.05;
    grandTotal.value = subtotal.value + banyakPPN.value;
    return true;
  }
}
