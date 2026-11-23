import 'package:get/get.dart';
import 'package:pasflutterapp/models/makananmodel.dart';
import 'package:pasflutterapp/controller/makanancontroller.dart';

class DetailMakananController extends GetxController {
  late MakananModel makanan;
  final controller = Get.put(MakananController());

  @override
  void onInit() {
    super.onInit();
    makanan = Get.arguments;
  }

  RxString get pilihanMakanan => makanan.namaMakanan.obs;
  get hargaMakanan => makanan.hargaMakanan.obs;

  var quantity = 0.obs;
  var subtotal = 0.0.obs;
  var banyakPPN = 0.0.obs;
  var grandTotal = 0.0.obs;

  void selectTicket(double price) {
    hargaMakanan.value = price;
  }

  void calculateTicket(int qty, double value) {
    quantity.value = qty;

    subtotal.value = hargaMakanan.value * qty;

    banyakPPN.value = hargaMakanan.value * 0.11;

    grandTotal.value = hargaMakanan.value + banyakPPN.value;
  }
}