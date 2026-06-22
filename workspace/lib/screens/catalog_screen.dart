import 'package:flutter/material.dart';
import '../cart.dart';
import '../data/products.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';

/// The boutique storefront: every product, with a cart button in the app bar.
class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lavender Boutique'),
        actions: [
          ValueListenableBuilder(
            valueListenable: Cart.instance.items,
            builder: (context, items, _) => IconButton(
              icon: Badge(
                label: Text('${items.length}'),
                isLabelVisible: items.isNotEmpty,
                child: const Icon(Icons.shopping_bag_outlined),
              ),
              tooltip: 'Cart',
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CartScreen()),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final product in kProducts)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ProductCard(
                product: product,
                onAdd: () => Cart.instance.add(product),
              ),
            ),
        ],
      ),
    );
  }
}
