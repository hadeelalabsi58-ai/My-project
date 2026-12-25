import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class CartItemTile extends StatelessWidget {
  final CartItem item;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onRemove;

  const CartItemTile({super.key, required this.item, required this.onIncrease,
    required this.onDecrease, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Card(child: Padding(
      padding: const EdgeInsets.all(12),
      child: Row(children: [
        Text(item.product.emoji, style: const TextStyle(fontSize: 36)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(item.product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text('${item.total.toStringAsFixed(0)} ريال'),
          Row(mainAxisSize: MainAxisSize.min, children: [
            IconButton(onPressed: onDecrease, icon: const Icon(Icons.remove_circle_outline)),
            Text('${item.quantity}'),
            IconButton(onPressed: onIncrease, icon: const Icon(Icons.add_circle_outline)),
          ]),
        ])),
        IconButton(onPressed: onRemove, icon: const Icon(Icons.delete_outline, color: Colors.red),
            tooltip: 'حذف المنتج'),
      ]),
    ));
  }
}
