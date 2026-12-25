import '../models/cart_item.dart';
import '../models/order.dart';

class OrderService {
  int _nextId = 1001;

  DeliveryOrder createOrder(List<CartItem> cartItems) {
    final copiedItems = cartItems
        .map((item) => CartItem(product: item.product, quantity: item.quantity))
        .toList();
    final total = copiedItems.fold<double>(0, (sum, item) => sum + item.total);
    return DeliveryOrder(
      id: _nextId++,
      items: copiedItems,
      total: total,
      createdAt: DateTime.now(),
    );
  }
}
