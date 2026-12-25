import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onAdd;

  const ProductCard({super.key, required this.product, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Center(child: Text(product.emoji, style: const TextStyle(fontSize: 54))),
          ),
          Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          Text(product.description, maxLines: 2, overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.grey.shade700, fontSize: 12)),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: Text('${product.price.toStringAsFixed(0)} ريال',
                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF123B6D)))),
            IconButton.filled(onPressed: onAdd, icon: const Icon(Icons.add),
                tooltip: 'إضافة إلى السلة'),
          ]),
        ]),
      ),
    );
  }
}
