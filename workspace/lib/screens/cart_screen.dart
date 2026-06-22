import 'package:flutter/material.dart';
import '../cart.dart';

/// The cart: everything added so far, plus a running total.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: ValueListenableBuilder(
        valueListenable: Cart.instance.items,
        builder: (context, items, _) {
          if (items.isEmpty) {
            return const Center(child: Text('Your cart is empty.'));
          }
          return Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    for (final product in items)
                      ListTile(
                        title: Text(product.name),
                        trailing: Text('\$${product.price.toStringAsFixed(2)}'),
                      ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total', style: Theme.of(context).textTheme.titleMedium),
                    Text('\$${Cart.instance.total.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.titleMedium),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
