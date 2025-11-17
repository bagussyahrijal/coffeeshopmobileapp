import '../models/product.dart';

final List<Product> sampleProducts = List.generate(8, (i) {
  final names = [
    'Americano',
    'Latte',
    'Cappuccino',
    'Mocha',
    'Espresso',
    'Affogato',
    'Cold Brew',
    'Iced Latte'
  ];
  final subs = [
    'Classic',
    'Creamy',
    'Foamy',
    'Chocolate',
    'Strong',
    'Dessert',
    'Smooth',
    'Chilled'
  ];
  final image = 'https://picsum.photos/seed/coffee${i + 1}/600/600';
  final price = 15000 + (i * 2500);
  return Product(
    id: i,
    title: names[i % names.length],
    subtitle: subs[i % subs.length],
    imageUrl: image,
    price: price,
  );
});
