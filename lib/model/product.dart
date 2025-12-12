import 'package:flutter/material.dart';

/// Modelo de datos para un ventilador
class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final IconData icon;
  final Color color;
  final int stock;
  final List<String> features;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.icon,
    required this.color,
    required this.stock,
    required this.features,
  });

  /// Crea una copia del producto con valores actualizados
  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? category,
    IconData? icon,
    Color? color,
    int? stock,
    List<String>? features,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      stock: stock ?? this.stock,
      features: features ?? this.features,
    );
  }
}