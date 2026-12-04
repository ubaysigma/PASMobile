import 'package:get/get.dart';
import "package:pasflutterapp/models/makananmodel.dart";

class MakananController extends GetxController {
  RxList<MakananModel> listMakanan = [
    MakananModel(
      namaMakanan: 'Nasi Goreng Spesial',
      hargaMakanan: '25.000',
      gambarMakanan: 'https://i.pinimg.com/236x/94/82/ab/9482ab2e248d249e7daa7fd6924c8d3b.jpg',
      deskripsiMakanan: 'Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk',
    ),
    MakananModel(
      namaMakanan: 'Ayam Bakar Madu',
      hargaMakanan: '30.000',
      gambarMakanan: 'https://i.pinimg.com/736x/2f/06/d0/2f06d07a94d9b1225928f4a43763d780.jpg',
      deskripsiMakanan:
          'Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.',
    ),
    MakananModel(
      namaMakanan: 'Sate Ayam Madura',
      hargaMakanan: '28.000',
      gambarMakanan: 'https://i.pinimg.com/736x/bb/75/70/bb7570da6f43be495d4c7c0c23975700.jpg',
      deskripsiMakanan:
          '10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.',
    ),
    MakananModel(
      namaMakanan: 'Mie Ayam Bakso',
      hargaMakanan: '20.000',
      gambarMakanan: 'https://storage.googleapis.com/paxelmarket_v3_bucket/migration-prod/2021/10/09A884E1-7CD8-4220-83EB-983C927FD122_1_105_c.jpeg',
      deskripsiMakanan: 'Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.',
    ),
    MakananModel(
      namaMakanan: 'Es Teh Manis Jumbo',
      hargaMakanan: '8.000',
      gambarMakanan: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcThmb7qceQD8FVPUQwF5BxPrUml6rp1UX8IZ1ISpifcvzjI-3rBpof1Q84&s=10',
      deskripsiMakanan: 'Minuman teh melati segar dengan gula asli dan es batu kristal.',
    ),
  ].obs;


  var keranjang = <MakananModel>[].obs;

  double _hargaAngka(MakananModel makanan) =>
      double.tryParse(makanan.hargaMakanan.replaceAll('.', '')) ?? 0.0;

  void tambahKeranjang(MakananModel makanan) {
    keranjang.add(makanan);
  }

  void hapuskeranjang(int index) {
    keranjang.removeAt(index);
  }

  // 1. Subtotal: jumlah harga makanan di keranjang
  double get subtotal {
    return keranjang.fold(0.0, (sum, item) => sum + _hargaAngka(item));
  }

  double get diskon => subtotal * 0.10;

  double get ppn => (subtotal - diskon) * 0.11;

  double get totalAkhir => (subtotal - diskon) + ppn;

  // 5. Konfirmasi dan reset keranjang
  void konfirmasikeranjang() {
    keranjang.clear();
  }
}
