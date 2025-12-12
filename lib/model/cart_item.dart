import 'product.dart';

/// Modelo de datos para un ítem en el carrito de compras
class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  /// Calcula el subtotal de este ítem
  double get subtotal => product.price * quantity;

  /// Incrementa la cantidad
  void incrementQuantity() {
    quantity++;
  }

  /// Decrementa la cantidad (mínimo 1)
  void decrementQuantity() {
    if (quantity > 1) {
      quantity--;
    }
  }
}