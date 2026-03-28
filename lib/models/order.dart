import 'order_item.dart';

enum OrderStatus { processing, completed, cancelled }

class Order {
  final String id;
  final List<OrderItem> items;
  final DateTime date;
  final OrderStatus status;

  Order({
    required this.id,
    required this.items,
    required this.date,
    required this.status,
  });

  double get totalAmount => items.fold(0.0, (sum, item) => sum + item.total);
}
