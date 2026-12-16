import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterBuilderController extends GetxController {
  // Variabel biasa (bukan .obs) untuk digunakan bersama GetBuilder
  int count = 0;

  void increment() {
    count++;
    update(); // Wajib dipanggil manual agar widget GetBuilder me-refresh UI
    _cekKelipatanSepuluh();
  }

  void decrement() {
    count--;
    update(); // Wajib dipanggil manual agar widget GetBuilder me-refresh UI
    _cekKelipatanSepuluh();
  }

  void _cekKelipatanSepuluh() {
    if (count > 0 && count % 10 == 0) {
      Get.snackbar(
        'Selamat!',
        'Counter (GetBuilder) telah mencapai kelipatan 10: $count',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    }
  }

  void confirmReset() {
    Get.defaultDialog(
      title: 'Konfirmasi',
      middleText: 'Yakin reset?',
      textCancel: 'Batal',
      textConfirm: 'Ya, Reset',
      confirmTextColor: Colors.white,
      onConfirm: () {
        count = 0;
        update(); // Wajib dipanggil manual setelah nilai dikembalikan ke 0
        Get.back();
      },
      onCancel: () {},
    );
  }
}