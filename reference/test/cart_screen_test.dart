import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:boutique/cart.dart';
import 'package:boutique/models/product.dart';
import 'package:boutique/screens/cart_screen.dart';

void main() {
  setUp(() => Cart.instance.clear());

  Widget harness() => const MaterialApp(home: CartScreen());

  testWidgets('renders local empty state correctly', (tester) async {
    await tester.pumpWidget(harness());

    // Expect app bar with expected title.
    expect(find.text('Your Cart'), findsOneWidget);

    // Expect "Your cart is empty." message since there are no items.
    expect(find.text('Your cart is empty.'), findsOneWidget);

    // Make sure Total row is not displayed
    expect(find.text('Total'), findsNothing);
  });

  testWidgets('displays products in the cart with name and formatted price', (tester) async {
    const product1 = Product(
      id: 'p1',
      name: 'Lavender Soap',
      price: 10.99,
      blurb: 'Organic lavender soap',
    );
    const product2 = Product(
      id: 'p2',
      name: 'Scented Candle',
      price: 15.50,
      blurb: 'Calming lavender candle',
    );

    Cart.instance.add(product1);
    Cart.instance.add(product2);

    await tester.pumpWidget(harness());

    // Verify products are in the list.
    expect(find.text('Lavender Soap'), findsOneWidget);
    expect(find.text('\$10.99'), findsOneWidget);

    expect(find.text('Scented Candle'), findsOneWidget);
    expect(find.text('\$15.50'), findsOneWidget);

    // Verify "Your cart is empty." message is NOT present.
    expect(find.text('Your cart is empty.'), findsNothing);
  });

  testWidgets('displays correct total price', (tester) async {
    const product1 = Product(
      id: 'p1',
      name: 'Lavender Soap',
      price: 12.00,
      blurb: 'Organic lavender soap',
    );
    const product2 = Product(
      id: 'p2',
      name: 'Scented Candle',
      price: 8.50,
      blurb: 'Calming lavender candle',
    );

    Cart.instance.add(product1);
    Cart.instance.add(product2);

    await tester.pumpWidget(harness());

    // Total should be $20.50
    expect(find.text('Total'), findsOneWidget);
    expect(find.text('\$20.50'), findsOneWidget);
  });

  testWidgets('dynamically updates when cart items change', (tester) async {
    await tester.pumpWidget(harness());

    // Initially empty
    expect(find.text('Your cart is empty.'), findsOneWidget);
    expect(find.text('Total'), findsNothing);

    // Add a product to the cart
    const product = Product(
      id: 'p1',
      name: 'Lavender Soap',
      price: 12.00,
      blurb: 'Organic lavender soap',
    );
    Cart.instance.add(product);

    // Update screen
    await tester.pump();

    // Verify that empty state is gone and are displaying product details and total
    expect(find.text('Your cart is empty.'), findsNothing);
    expect(find.text('Lavender Soap'), findsOneWidget);
    expect(find.text('\$12.00'), findsNWidgets(2)); // Once for product price, once for total price
    expect(find.text('Total'), findsOneWidget);

    // Clear the cart
    Cart.instance.clear();
    await tester.pump();

    // Verify that empty state is restored
    expect(find.text('Your cart is empty.'), findsOneWidget);
    expect(find.text('Lavender Soap'), findsNothing);
    expect(find.text('Total'), findsNothing);
  });
}
