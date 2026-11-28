import 'package:flutter/material.dart';
import '../data/sample_products.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/product_tile.dart';
import 'product_detail_page.dart';

class CatalogPage extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const CatalogPage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  void _openDetail(BuildContext context, Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailPage(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Responsive Catalog'),
        actions: [
          IconButton(
            tooltip: isDarkMode ? 'Switch to Light Mode' : 'Switch to Dark Mode',
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: onToggleTheme,
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          if (width < 600) {
            return ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: sampleProducts.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final product = sampleProducts[index];
                return ProductTile(
                  product: product,
                  onTap: () => _openDetail(context, product),
                );
              },
            );
          }

          final crossAxisCount = width >= 840 ? 3 : 2;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: sampleProducts.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.82,
            ),
            itemBuilder: (context, index) {
              final product = sampleProducts[index];
              return ProductCard(
                product: product,
                onTap: () => _openDetail(context, product),
              );
            },
          );
        },
      ),
    );
  }
}   