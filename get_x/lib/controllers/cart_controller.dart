import 'package:get/get.dart';
import '../models/product.dart';

class CartController extends GetxController {
  // Mapa con producto y cantidad
  var cartItems = <Product, int>{}.obs;

  void addToCart(Product product) {
    if (cartItems.containsKey(product)) {
      cartItems[product] = cartItems[product]! + 1;
    } else {
      cartItems[product] = 1;
    }
    Get.snackbar("Producto agregado", "${product.name} añadido al carrito");
  }

  void removeFromCart(Product product) {
    if (cartItems.containsKey(product) && cartItems[product]! > 1) {
      cartItems[product] = cartItems[product]! - 1;
    } else {
      cartItems.remove(product);
    }
    Get.snackbar("Producto eliminado", "${product.name} eliminado del carrito");
  }

  int get itemCount => cartItems.values.fold(0, (sum, qty) => sum + qty);

  double get totalPrice => cartItems.entries.fold(
    0,
    (sum, item) => sum + (item.key.price * item.value),
  );
}
