import 'package:flutter/material.dart';
import '../data/cart.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  String _fmt(DateTime d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.day)}.${two(d.month)}.${d.year} ${two(d.hour)}:${two(d.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My orders', style: TextStyle(fontSize: 18)),
      ),
      body: orders.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 64,
                    color: Colors.black26,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No orders yet',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Your completed orders will appear here',
                    style: TextStyle(color: Colors.black45),
                  ),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final o = orders[i];
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Theme(
                    data: Theme.of(
                      context,
                    ).copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xFFEBE3FF),
                        child: Icon(
                          Icons.receipt_long,
                          color: Color(0xFF6C4CF1),
                        ),
                      ),
                      title: Text(
                        'Order #${o.number}',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        '${_fmt(o.date)} • ${o.items.length} ürün',
                      ),
                      trailing: Text(
                        '\$${o.total.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6C4CF1),
                        ),
                      ),
                      children: o.items
                          .map(
                            (p) => ListTile(
                              dense: true,
                              title: Text(p.name),
                              trailing: Text('\$${p.price.toStringAsFixed(0)}'),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
