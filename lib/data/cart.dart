import '../models/product.dart';

// Basit sepet simülasyonu: ürünler bellekte bir listede tutulur.
class Cart {
  static final List<Product> items = [];

  static void add(Product product) => items.add(product);

  static void remove(Product product) => items.remove(product);

  static bool contains(Product product) => items.any((p) => p.id == product.id);

  static double get total => items.fold(0, (sum, p) => sum + p.price);
}
