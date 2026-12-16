import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/counter_builder_controller.dart';

/*
 * PERBEDAAN PERILAKU Obx vs GetBuilder:
 * 1. Obx bekerja secara reaktif (otomatis). Widget langsung di-rebuild setiap kali
 *    nilai variabel bertipe .obs berubah tanpa perlu perintah tambahan.
 * 2. GetBuilder bekerja secara manual (non-reaktif). Menggunakan variabel biasa
 *    dan hanya me-rebuild UI ketika method update() dipanggil secara eksplisit
 *    di dalam controller, sehingga lebih hemat memori jika pembaruan UI ingin dikontrol.
 */
class CounterBuilderPage extends StatelessWidget {
  const CounterBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: GetBuilder<CounterBuilderController>(
          init: CounterBuilderController(),
          builder: (controller) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Versi 2: Manual Update (GetBuilder)',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'UI hanya update saat method update() dipanggil manual di controller',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 32),

                Text(
                  '${controller.count}',
                  style: const TextStyle(
                    fontSize: 64,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(height: 32),

                // Tombol Kurang, Reset, dan Tambah
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: controller.decrement,
                      icon: const Icon(Icons.remove),
                      label: const Text('Kurang'),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton.icon(
                      onPressed: controller.confirmReset,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reset'),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      onPressed: controller.increment,
                      icon: const Icon(Icons.add),
                      label: const Text('Tambah'),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}