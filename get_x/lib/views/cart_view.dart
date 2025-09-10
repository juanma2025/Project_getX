import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';

class CartView extends StatelessWidget {
  final CartController cartController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mi Carrito")),
      body: Obx(() {
        if (cartController.cartItems.isEmpty) {
          return const Center(child: Text("El carrito está vacío"));
        }
        return Column(
          children: [
            Expanded(
              child: ListView(
                children: cartController.cartItems.entries.map((entry) {
                  final product = entry.key;
                  final qty = entry.value;
                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: ListTile(
                      title: Text(product.name),
                      subtitle: Text("Precio: \$${product.price}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () =>
                                cartController.removeFromCart(product),
                          ),
                          Text("$qty"),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () => cartController.addToCart(product),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
              child: Obx(
                () => Text(
                  "Total: \$${cartController.totalPrice.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
