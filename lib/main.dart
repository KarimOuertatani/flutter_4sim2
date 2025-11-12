import 'package:flutter/material.dart';
import 'package:workshop_4sim2_2526/product_page.dart';

import 'home/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "G-STORE ESPRIT",
      home: ProductPage(),
    );
  }
}
