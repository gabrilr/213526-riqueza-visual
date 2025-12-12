import 'package:flutter/material.dart';
import '../model/product.dart';

/// ViewModel que gestiona el estado y lógica de los productos
class ProductsViewModel extends ChangeNotifier {
  List<Product> _products = [];
  String _selectedCategory = 'Todos';
  String _searchQuery = '';

  ProductsViewModel() {
    _initializeProducts();
  }

  // Getters
  List<Product> get products => _filteredProducts;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;

  List<String> get categories => [
    'Todos',
    'Torre',
    'Mesa',
    'Techo',
    'Pared',
    'Industrial'
  ];

  /// Inicializa los productos de ejemplo
  void _initializeProducts() {
    _products = [
      Product(
        id: '1',
        name: 'Ventilador Torre Deluxe',
        description: 'Torre oscilante con control remoto',
        price: 1299.99,
        category: 'Torre',
        icon: Icons.calendar_view_day,
        color: const Color(0xFF2196F3),
        stock: 15,
        features: ['Control remoto', '3 velocidades', 'Temporizador'],
      ),
      Product(
        id: '2',
        name: 'Ventilador Mesa Compacto',
        description: 'Perfecto para escritorio',
        price: 449.99,
        category: 'Mesa',
        icon: Icons.circle_outlined,
        color: const Color(0xFF4CAF50),
        stock: 28,
        features: ['2 velocidades', 'Silencioso', 'USB'],
      ),
      Product(
        id: '3',
        name: 'Ventilador Techo Premium',
        description: 'Con luz LED integrada',
        price: 2499.99,
        category: 'Techo',
        icon: Icons.light,
        color: const Color(0xFFFF9800),
        stock: 8,
        features: ['Luz LED', '5 aspas', 'Control remoto'],
      ),
      Product(
        id: '4',
        name: 'Ventilador Pared Oscilante',
        description: 'Montaje en pared, ahorra espacio',
        price: 799.99,
        category: 'Pared',
        icon: Icons.crop_square,
        color: const Color(0xFF9C27B0),
        stock: 12,
        features: ['Oscilante', '3 velocidades', 'Silencioso'],
      ),
      Product(
        id: '5',
        name: 'Ventilador Industrial Pro',
        description: 'Alta potencia para espacios grandes',
        price: 3999.99,
        category: 'Industrial',
        icon: Icons.settings,
        color: const Color(0xFFE91E63),
        stock: 5,
        features: ['Alta potencia', 'Metal resistente', 'Oscilante'],
      ),
      Product(
        id: '6',
        name: 'Ventilador Torre Smart',
        description: 'Con WiFi y control por app',
        price: 1899.99,
        category: 'Torre',
        icon: Icons.view_day,
        color: const Color(0xFF00BCD4),
        stock: 10,
        features: ['WiFi', 'App control', 'Temporizador'],
      ),
      Product(
        id: '7',
        name: 'Ventilador Mesa Retro',
        description: 'Diseño vintage elegante',
        price: 699.99,
        category: 'Mesa',
        icon: Icons.brightness_1_outlined,
        color: const Color(0xFF795548),
        stock: 20,
        features: ['Diseño retro', '3 velocidades', 'Metal'],
      ),
      Product(
        id: '8',
        name: 'Ventilador Techo Moderno',
        description: 'Diseño minimalista',
        price: 1799.99,
        category: 'Techo',
        icon: Icons.wb_sunny_outlined,
        color: const Color(0xFF607D8B),
        stock: 6,
        features: ['Diseño moderno', '3 aspas', 'Silencioso'],
      ),
    ];
    notifyListeners();
  }

  /// Obtiene productos filtrados por categoría y búsqueda
  List<Product> get _filteredProducts {
    var filtered = _products;

    // Filtrar por categoría
    if (_selectedCategory != 'Todos') {
      filtered = filtered
          .where((p) => p.category == _selectedCategory)
          .toList();
    }

    // Filtrar por búsqueda
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where((p) =>
      p.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          p.description.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    return filtered;
  }

  /// Cambia la categoría seleccionada
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  /// Actualiza la consulta de búsqueda
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  /// Obtiene un producto por su ID
  Product? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Reduce el stock de un producto
  void reduceStock(String productId, int quantity) {
    final index = _products.indexWhere((p) => p.id == productId);
    if (index != -1) {
      _products[index] = _products[index].copyWith(
        stock: _products[index].stock - quantity,
      );
      notifyListeners();
    }
  }
}