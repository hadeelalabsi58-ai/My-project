import 'package:flutter/material.dart';
import '../models/order.dart';

class OrderStatusScreen extends StatelessWidget {
  final DeliveryOrder order;
  const OrderStatusScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    const steps = [
      ('تم استلام الطلب', Icons.receipt_long),
      ('قيد التجهيز', Icons.restaurant),
      ('الطلب في الطريق', Icons.delivery_dining),
      ('تم التوصيل', Icons.check_circle),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('حالة الطلب')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        const Icon(Icons.check_circle_outline, size: 64, color: Colors.green),
        const SizedBox(height: 8),
        const Center(child: Text('تم تأكيد طلبك', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
        Center(child: Text('رقم الطلب: ${order.id}')),
        const SizedBox(height: 24),
        ...List.generate(steps.length, (index) => ListTile(
          leading: CircleAvatar(child: Icon(steps[index].$2)),
          title: Text(steps[index].$1),
          subtitle: index == 0 ? const Text('تم تسجيل الطلب بنجاح') : null,
          trailing: index == 0 ? const Icon(Icons.check, color: Colors.green) : null,
        )),
        const Divider(),
        ListTile(title: const Text('إجمالي الطلب'), trailing: Text('${order.total.toStringAsFixed(0)} ريال')),
      ]),
    );
  }
}
