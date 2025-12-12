import 'package:flutter/material.dart';
import '../model/cart_item.dart';
import '../model/product.dart';

/// ViewModel que gestiona el estado y lógica del carrito de compras
class CartViewModel extends ChangeNotifier {
  final List<CartItem> _items = [];
  int _totalSales = 0;
  double _totalRevenue = 0.0;

  // Getters
  List<CartItem> get items => _items;
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  int get totalSales => _totalSales;
  double get totalRevenue => _totalRevenue;

  /// Calcula el total del carrito
  double get total {
    return _items.fold(0.0, (sum, item) => sum + item.subtotal);
  }

  /// Calcula el IVA (16%)
  double get tax {
    return total * 0.16;
  }

  /// Calcula el gran total (con IVA)
  double get grandTotal {
    return total + tax;
  }

  /// Agrega un producto al carrito
  void addProduct(Product product) {
    if (product.stock <= 0) {
      return; // No agregar si no hay stock
    }

    final existingIndex = _items.indexWhere(
          (item) => item.product.id == product.id,
    );

    if (existingIndex != -1) {
      // El producto ya está en el carrito, incrementar cantidad
      if (_items[existingIndex].quantity < product.stock) {
        _items[existingIndex].incrementQuantity();
      }
    } else {
      // Agregar nuevo producto al carrito
      _items.add(CartItem(product: product));
    }

    notifyListeners();
  }

  /// Elimina un producto del carrito
  void removeProduct(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  /// Incrementa la cantidad de un producto en el carrito
  void incrementQuantity(String productId) {
    final index = _items.indexWhere(
          (item) => item.product.id == productId,
    );

    if (index != -1) {
      final item = _items[index];
      if (item.quantity < item.product.stock) {
        item.incrementQuantity();
        notifyListeners();
      }
    }
  }

  /// Decrementa la cantidad de un producto en el carrito
  void decrementQuantity(String productId) {
    final index = _items.indexWhere(
          (item) => item.product.id == productId,
    );

    if (index != -1) {
      _items[index].decrementQuantity();
      notifyListeners();
    }
  }

  /// Completa la venta y limpia el carrito
  void completeSale() {
    if (_items.isEmpty) return;

    _totalSales += itemCount;
    _totalRevenue += grandTotal;
    _items.clear();
    notifyListeners();
  }

  /// Limpia el carrito sin registrar venta
  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  /// Verifica si un producto está en el carrito
  bool hasProduct(String productId) {
    return _items.any((item) => item.product.id == productId);
  }

  /// Obtiene la cantidad de un producto en el carrito
  int getProductQuantity(String productId) {
    try {
      final item = _items.firstWhere(
            (item) => item.product.id == productId,
      );
      return item.quantity;
    } catch (e) {
      return 0;
    }
  }
}