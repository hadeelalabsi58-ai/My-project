import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class CheckoutScreen extends StatefulWidget {
  final List<CartItem> items;
  final double total;
  final VoidCallback onConfirm;
  const CheckoutScreen({super.key, required this.items, required this.total, required this.onConfirm});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose(); _phoneController.dispose(); _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إتمام الطلب')),
      body: Form(key: _formKey, child: ListView(padding: const EdgeInsets.all(16), children: [
        const Text('بيانات التوصيل', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        TextFormField(controller: _nameController, decoration: const InputDecoration(labelText: 'الاسم', border: OutlineInputBorder()), validator: _required),
        const SizedBox(height: 12),
        TextFormField(controller: _phoneController, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'رقم الهاتف', border: OutlineInputBorder()), validator: _required),
        const SizedBox(height: 12),
        TextFormField(controller: _addressController, maxLines: 2, decoration: const InputDecoration(labelText: 'عنوان التوصيل', border: OutlineInputBorder()), validator: _required),
        const SizedBox(height: 24),
        const Text('ملخص الطلب', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ...widget.items.map((item) => ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(item.product.name),
          subtitle: Text('الكمية: ${item.quantity}'),
          trailing: Text('${item.total.toStringAsFixed(0)} ريال'),
        )),
        const Divider(),
        ListTile(title: const Text('الإجمالي', style: TextStyle(fontWeight: FontWeight.bold)),
          trailing: Text('${widget.total.toStringAsFixed(0)} ريال', style: const TextStyle(fontWeight: FontWeight.bold))),
        const SizedBox(height: 12),
        SizedBox(height: 48, child: FilledButton(onPressed: () {
          if (_formKey.currentState!.validate()) widget.onConfirm();
        }, child: const Text('تأكيد الطلب'))),
      ])),
    );
  }

  String? _required(String? value) => value == null || value.trim().isEmpty ? 'هذا الحقل مطلوب' : null;
}
