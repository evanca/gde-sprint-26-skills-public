import '../models/product.dart';

/// The boutique's static catalog. No backend — the data lives here.
const List<Product> kProducts = [
  Product(
    id: 'lavender-mist',
    name: 'Lavender Sleep Mist',
    price: 18.0,
    blurb: 'A calming pillow spray for slow evenings.',
  ),
  Product(
    id: 'strawberry-balm',
    name: 'Strawberry Lip Balm',
    price: 6.5,
    blurb: 'Tinted, glossy, and quietly sweet.',
  ),
  Product(
    id: 'pearl-clips',
    name: 'Pearl Hair Clips',
    price: 12.0,
    blurb: 'A set of three, for soft little updos.',
  ),
  Product(
    id: 'journaling-kit',
    name: 'Journaling Kit',
    price: 24.0,
    blurb: 'Dotted pages, a fine liner, and three stickers.',
  ),
];
