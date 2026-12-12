import 'package:flutter/material.dart';

import '../data/cart.dart';
import '../utils/format.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final items = Cart.items;

    return Scaffold(
      appBar: AppBar(title: const Text('Sepetim')),
      body: items.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.shopping_bag_outlined, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 12),
                  const Text('Sepetin boş',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('Kamp için ürün eklemeye başla.',
                      style: TextStyle(color: Colors.grey[600])),
                ],
              ),
            )
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final product = items[index];
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(product.image, width: 52, height: 52, fit: BoxFit.cover),
                  ),
                  title: Text(product.name),
                  subtitle: Text(formatPrice(product.price)),
                  trailing: IconButton(
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: () => setState(() => Cart.remove(product)),
                  ),
                );
              },
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Toplam', style: TextStyle(fontSize: 16)),
                  Text(
                    formatPrice(Cart.total),
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: items.isEmpty
                      ? null
                      : () {
                          setState(() => Cart.items.clear());
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Siparişin alındı (simülasyon)')),
                          );
                        },
                  style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
                  child: const Text('Siparişi tamamla'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
