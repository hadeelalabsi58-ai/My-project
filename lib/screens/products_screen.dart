import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_service.dart';
import '../widgets/product_card.dart';

class ProductsScreen extends StatefulWidget {
  final void Function(Product) onAdd;
  const ProductsScreen({super.key, required this.onAdd});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final ProductService _service = ProductService();
  final TextEditingController _searchController = TextEditingController();
  String _search = '';
  String _category = 'الكل';
  final List<String> _categories = const ['الكل', 'وجبات', 'مشروبات'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final products = _service.getProducts(search: _search, category: _category);
    return Column(children: [
      Padding(padding: const EdgeInsets.fromLTRB(16, 12, 16, 8), child: TextField(
        controller: _searchController,
        textDirection: TextDirection.rtl,
        decoration: InputDecoration(
          hintText: 'ابحث عن منتج', prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
        onChanged: (value) => setState(() => _search = value),
      )),
      SizedBox(height: 48, child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16), scrollDirection: Axis.horizontal,
        itemCount: _categories.length, separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = _categories[index];
          return ChoiceChip(label: Text(category), selected: _category == category,
            onSelected: (_) => setState(() => _category = category));
        },
      )),
      Expanded(child: products.isEmpty
          ? const Center(child: Text('لا توجد منتجات مطابقة'))
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 260, mainAxisExtent: 250,
                crossAxisSpacing: 10, mainAxisSpacing: 10),
              itemCount: products.length,
              itemBuilder: (context, index) => ProductCard(
                product: products[index], onAdd: () => widget.onAdd(products[index])),
            )),
    ]);
  }
}
