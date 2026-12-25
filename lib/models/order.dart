import 'cart_item.dart';

enum OrderStatus { received, preparing, onTheWay, delivered }

class DeliveryOrder {
  final int id;
  final List<CartItem> items;
  final double total;
  final DateTime createdAt;
  final OrderStatus status;

  DeliveryOrder({
    required this.id,
    required this.items,
    required this.total,
    required this.createdAt,
    this.status = OrderStatus.received,
  });
}
