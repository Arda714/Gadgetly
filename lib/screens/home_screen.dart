import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../data/cart.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> _all = [];
  String _query = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final raw = await rootBundle.loadString('assets/products.json');
    final List<dynamic> data = json.decode(raw);
    setState(() {
      _all = data.map((e) => Product.fromJson(e)).toList();
    });
  }

  void _openDetail(Product product) {
    Navigator.pushNamed(
      context,
      '/detail',
      arguments: product,
    ).then((_) => setState(() {}));
  }

  void _openCart() {
    Navigator.pushNamed(context, '/cart').then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _all
        .where((p) => p.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Discover',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 26,
                color: Color(0xFF2B1B6B),
              ),
            ),
            Text(
              'Find your perfect device.',
              style: TextStyle(fontSize: 12, color: Colors.black45),
            ),
          ],
        ),
        actions: [
          // Siparişlerim butonu (orders_screen.dart ve '/orders' route'u
          // yoksa bu IconButton'ı sil)
          IconButton(
            icon: const Icon(
              Icons.receipt_long_outlined,
              color: Color(0xFF6C4CF1),
            ),
            tooltip: 'My orders',
            onPressed: () => Navigator.pushNamed(context, '/orders'),
          ),
          Container(
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF6C4CF1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: Badge(
                isLabelVisible: cartItems.isNotEmpty,
                label: Text('${cartItems.length}'),
                child: const Icon(
                  Icons.shopping_bag_outlined,
                  color: Colors.white,
                ),
              ),
              onPressed: _openCart,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 8),
            TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'Search products',
                hintStyle: const TextStyle(color: Colors.black38),
                prefixIcon: const Icon(Icons.search, color: Color(0xFF6C4CF1)),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 14),
            // Banner: yükseklik sabit değil, görsel oranına göre ayarlanır
            // (Instagram ve site yazıları kesilmez)
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                'assets/images/banner.png',
                width: double.infinity,
                fit: BoxFit.fitWidth,
                errorBuilder: (_, _, _) => Container(
                  height: 100,
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF6C4CF1),
                        Color(0xFFEC4899),
                        Color(0xFFFF9F43),
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                  alignment: Alignment.centerLeft,
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'GIFT STORE',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 22,
                          letterSpacing: 2,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Yeni yıl fırsatları seni bekliyor',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: filtered.isEmpty
                  ? const Center(child: Text('Ürün bulunamadı'))
                  : GridView.builder(
                      itemCount: filtered.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 14,
                            crossAxisSpacing: 14,
                            childAspectRatio: 0.7,
                          ),
                      itemBuilder: (context, i) => ProductCard(
                        product: filtered[i],
                        onTap: () => _openDetail(filtered[i]),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
