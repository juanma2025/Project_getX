import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/product_list_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // Cambiamos a GetMaterialApp
      debugShowCheckedModeBanner: false,
      title: 'Carrito de Compras con GetX',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ProductListView(),
    );
  }
}
