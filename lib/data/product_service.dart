import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product.dart';

// Ürünler bir API yerine assets içindeki JSON dosyasından okunuyor (simülasyon).
class ProductService {
  static Future<List<Product>> getProducts() async {
    final text = await rootBundle.loadString('assets/data/products.json');
    final List list = jsonDecode(text);
    return list.map((item) => Product.fromJson(item)).toList();
  }
}
