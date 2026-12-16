import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/counter_obx_controller.dart';

class CounterObxPage extends StatelessWidget {
  CounterObxPage({super.key});

  // Menyuntikkan CounterObxController ke aplikasi dengan Get.put()
  final CounterObxController controller = Get.put(CounterObxController());

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Versi 1: Reactive State (Obx)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'UI update otomatis setiap variabel .obs berubah tanpa setState()',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 32),

            // Obx memantau perubahan controller.count secara otomatis
            Obx(
                  () => Text(
                '${controller.count}',
                style: const TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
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
        ),
      ),
    );
  }
}