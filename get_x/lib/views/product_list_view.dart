import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';
import '../models/product.dart';
import 'cart_view.dart';

class ProductListView extends StatelessWidget {
  final CartController cartController = Get.put(CartController());

  final products = [
    Product(id: 1, name: "Camiseta", price: 20.0),
    Product(id: 2, name: "Pantalón", price: 35.0),
    Product(id: 3, name: "Zapatos", price: 50.0),
    Product(id: 4, name: "Chaqueta", price: 70.0),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tienda"),
        actions: [
          Obx(
            () => Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: () => Get.to(() => CartView()),
                ),
                if (cartController.itemCount > 0)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        "${cartController.itemCount}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];
          return Card(
            child: ListTile(
              title: Text(p.name),
              subtitle: Text("\$${p.price}"),
              trailing: ElevatedButton.icon(
                onPressed: () => cartController.addToCart(p),
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text("Agregar"),
              ),
            ),
          );
        },
      ),
    );
  }
}
