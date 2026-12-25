import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../widgets/cart_item_tile.dart';

class CartScreen extends StatelessWidget {
  final List<CartItem> items;
  final void Function(CartItem) onIncrease;
  final void Function(CartItem) onDecrease;
  final void Function(CartItem) onRemove;
  final VoidCallback onCheckout;

  const CartScreen({super.key, required this.items, required this.onIncrease,
    required this.onDecrease, required this.onRemove, required this.onCheckout});

  @override
  Widget build(BuildContext context) {
    final total = items.fold<double>(0, (sum, item) => sum + item.total);
    if (items.isEmpty) return const Center(child: Text('سلة المشتريات فارغة'));
    return Column(children: [
      Expanded(child: ListView.builder(padding: const EdgeInsets.all(12), itemCount: items.length,
        itemBuilder: (context, index) => CartItemTile(item: items[index],
          onIncrease: () => onIncrease(items[index]),
          onDecrease: () => onDecrease(items[index]),
          onRemove: () => onRemove(items[index])))),
      SafeArea(top: false, child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Text('الإجمالي', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text('${total.toStringAsFixed(0)} ريال', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ]),
        const SizedBox(height: 12),
        SizedBox(width: double.infinity, child: FilledButton(
          onPressed: onCheckout, child: const Text('إتمام الطلب'))),
      ]))),
    ]);
  }
}
