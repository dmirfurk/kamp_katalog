import 'package:flutter/material.dart';

import '../data/cart.dart';
import '../data/product_service.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> products = [];
  String search = '';
  String category = 'Tümü';
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future<void> loadProducts() async {
    final list = await ProductService.getProducts();
    setState(() {
      products = list;
      loading = false;
    });
  }

  List<String> get categories {
    return ['Tümü', ...products.map((p) => p.category).toSet()];
  }

  List<Product> get filteredProducts {
    return products.where((p) {
      final matchesSearch = p.name.toLowerCase().contains(search.toLowerCase());
      final matchesCategory = category == 'Tümü' || p.category == category;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  // Detay veya sepet sayfasından dönünce sepet sayısını yenile
  Future<void> openPage(String route, {Object? arguments}) async {
    await Navigator.pushNamed(context, route, arguments: arguments);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final list = filteredProducts;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Keşfet', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            onPressed: () => openPage('/cart'),
            icon: Badge(
              isLabelVisible: Cart.items.isNotEmpty,
              label: Text('${Cart.items.length}'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Kampa ne lazımsa burada.',
                            style: TextStyle(color: Colors.grey[600])),
                        const SizedBox(height: 12),
                        TextField(
                          onChanged: (value) => setState(() => search = value),
                          decoration: InputDecoration(
                            hintText: 'Ürün ara',
                            prefixIcon: const Icon(Icons.search),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Stack(
                            children: [
                              Image.asset(
                                'assets/images/banner.jpg',
                                height: 160,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                              Container(
                                height: 160,
                                width: double.infinity,
                                padding: const EdgeInsets.all(16),
                                color: Colors.black38,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text('Doğaya hazır mısın?',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF3C24F),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: const Text('Kamp ürünlerinde %20 indirim',
                                          style: TextStyle(fontWeight: FontWeight.w600)),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 40,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: categories.map((c) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: ChoiceChip(
                                  label: Text(c),
                                  selected: category == c,
                                  onSelected: (_) => setState(() => category = c),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
                if (list.isEmpty)
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Center(child: Text('Aradığın ürün bulunamadı.')),
                    ),
                  ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  sliver: SliverGrid.builder(
                    itemCount: list.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.72,
                    ),
                    itemBuilder: (context, index) {
                      final product = list[index];
                      return ProductCard(
                        product: product,
                        onTap: () => openPage('/detail', arguments: product),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
