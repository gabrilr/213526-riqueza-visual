import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/cart_viewmodel.dart';
import '../viewmodel/products_viewmodel.dart';
import 'widgets/header_widget.dart';
import 'widgets/stats_widget.dart' hide HeaderWidget;
import 'widgets/category_filter_widget.dart';
import 'widgets/search_bar_widget.dart';
import 'widgets/products_grid_widget.dart';
import 'widgets/cart_widget.dart';
import 'widgets/animated_background.dart';

/// Vista principal del sistema POS
/// Implementa el patrón MVVM con Provider
class POSDashboard extends StatelessWidget {
  const POSDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fondo animado con gradiente
          const AnimatedBackground(),

          // Contenido principal
          SafeArea(
            child: Column(
              children: [
                // Header con título e información
                const HeaderWidget(),

                // Estadísticas de ventas
                const StatsWidget(),

                // Barra de búsqueda
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: SearchBarWidget(),
                ),

                const SizedBox(height: 12),

                // Filtro de categorías
                const CategoryFilterWidget(),

                const SizedBox(height: 8),

                // Grid de productos y carrito
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Grid de productos (70% del ancho)
                      Expanded(
                        flex: 7,
                        child: ProductsGridWidget(),
                      ),

                      // Carrito de compras (30% del ancho)
                      Expanded(
                        flex: 3,
                        child: CartWidget(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}