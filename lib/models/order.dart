import 'product.dart';

class Order {
  final int number;
  final DateTime date;
  final List<Product> items;
  final double total;

  const Order({
    required this.number,
    required this.date,
    required this.items,
    required this.total,
  });
}
