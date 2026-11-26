import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app_binding.dart';
import 'presentasion/pages/barang_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Aplikasi CRUD Barang',
      debugShowCheckedModeBanner: false,
      initialBinding: AppBinding(),
      home: const BarangPage(),
    );
  }
}
