import 'package:flutter/material.dart';
import 'screens/catalog_screen.dart';

void main() => runApp(const BoutiqueApp());

class BoutiqueApp extends StatelessWidget {
  const BoutiqueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lavender Boutique',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF8B6FB0),
        useMaterial3: true,
      ),
      home: const CatalogScreen(),
    );
  }
}
