import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pages/counter_obx_page.dart';
import 'pages/counter_builder_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas 9 - Counter GetX',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Refactor Counter — GetX'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Versi 1: Obx'),
                Tab(text: 'Versi 2: GetBuilder'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              CounterObxPage(),
              const CounterBuilderPage(),
            ],
          ),
        ),
      ),
    );
  }
}