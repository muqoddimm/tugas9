import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterObxController extends GetxController {
  // Variabel reaktif (.obs): UI otomatis ter-update saat nilainya berubah
  var count = 0.obs;

  void increment() {
    count++;
    _cekKelipatanSepuluh();
  }

  void decrement() {
    count--;
    _cekKelipatanSepuluh();
  }

  // Menampilkan Get.snackbar() tanpa BuildContext saat mencapai kelipatan 10 (10, 20, 30, ...)
  void _cekKelipatanSepuluh() {
    if (count.value > 0 && count.value % 10 == 0) {
      Get.snackbar(
        'Selamat!',
        'Counter (Obx) telah mencapai kelipatan 10: ${count.value}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    }
  }

  // Menampilkan Get.defaultDialog() konfirmasi sebelum reset ke 0
  void confirmReset() {
    Get.defaultDialog(
      title: 'Konfirmasi',
      middleText: 'Yakin reset?',
      textCancel: 'Batal',
      textConfirm: 'Ya, Reset',
      confirmTextColor: Colors.white,
      onConfirm: () {
        count.value = 0;
        Get.back(); // Menutup dialog konfirmasi
      },
      onCancel: () {},
    );
  }
}