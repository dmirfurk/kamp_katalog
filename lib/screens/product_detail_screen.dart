import 'package:flutter/material.dart';

import '../data/cart.dart';
import '../models/product.dart';
import '../utils/format.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  void toggleCart() {
    final product = widget.product;
    final inCart = Cart.contains(product);

    setState(() {
      if (inCart) {
        Cart.items.removeWhere((p) => p.id == product.id);
      } else {
        Cart.add(product);
      }
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(inCart ? 'Sepetten çıkarıldı' : 'Sepete eklendi'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final inCart = Cart.contains(product);

    return Scaffold(
      appBar: AppBar(title: Text(product.category)),
      body: ListView(
        children: [
          Image.asset(product.image, height: 300, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(product.tagline, style: TextStyle(color: Colors.grey[600])),
                const SizedBox(height: 16),
                const Text('Açıklama',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(product.description, style: const TextStyle(height: 1.4)),
                const SizedBox(height: 16),
                const Text('Özellikler',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  children: product.specs.entries.map((spec) {
                    return Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(spec.key,
                                style: TextStyle(fontSize: 11, color: Colors.grey[600])),
                            Text(spec.value,
                                style: const TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Text(
                formatPrice(product.price),
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: FilledButton.icon(
                  onPressed: toggleCart,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: inCart ? Colors.grey[700] : null,
                  ),
                  icon: Icon(inCart ? Icons.remove_shopping_cart : Icons.add_shopping_cart),
                  label: Text(inCart ? 'Sepetten çıkar' : 'Sepete ekle'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
