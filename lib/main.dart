import 'package:flutter/material.dart';
import 'models/cart_item.dart';
import 'models/order.dart';
import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/order_status_screen.dart';
import 'screens/products_screen.dart';
import 'services/order_service.dart';

void main() => runApp(const DeliveryApp());

class DeliveryApp extends StatelessWidget {
  const DeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF123B6D);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'تطبيق توصيل الطلبات',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: primary),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC), useMaterial3: true,
        appBarTheme: const AppBarTheme(backgroundColor: primary, foregroundColor: Colors.white, centerTitle: true)),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<CartItem> _cart = [];
  final OrderService _orderService = OrderService();
  int _selectedIndex = 0;

  double get _total => _cart.fold<double>(0, (sum, item) => sum + item.total);

  void _addProduct(Product product) {
    setState(() {
      final index = _cart.indexWhere((item) => item.product.id == product.id);
      if (index >= 0) { _cart[index].quantity++; }
      else { _cart.add(CartItem(product: product)); }
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('تمت إضافة ${product.name} إلى السلة'), duration: const Duration(seconds: 1)));
  }

  void _increase(CartItem item) => setState(() => item.quantity++);
  void _decrease(CartItem item) => setState(() {
    if (item.quantity > 1) { item.quantity--; } else { _cart.remove(item); }
  });
  void _remove(CartItem item) => setState(() => _cart.remove(item));

  Future<void> _checkout() async {
    if (_cart.isEmpty) return;
    final order = await Navigator.push<DeliveryOrder>(context, MaterialPageRoute(builder: (_) => CheckoutScreen(
      items: _cart, total: _total, onConfirm: () {
        final created = _orderService.createOrder(_cart);
        Navigator.pop(context, created);
      })));
    if (!mounted || order == null) return;
    setState(() { _cart.clear(); _selectedIndex = 0; });
    await Navigator.push(context, MaterialPageRoute(builder: (_) => OrderStatusScreen(order: order)));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ProductsScreen(onAdd: _addProduct),
      CartScreen(items: _cart, onIncrease: _increase, onDecrease: _decrease,
        onRemove: _remove, onCheckout: _checkout),
    ];
    return Directionality(textDirection: TextDirection.rtl, child: Scaffold(
      appBar: AppBar(title: Text(_selectedIndex == 0 ? 'المنتجات' : 'سلة المشتريات')),
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: [
          const NavigationDestination(icon: Icon(Icons.storefront_outlined), selectedIcon: Icon(Icons.storefront), label: 'المنتجات'),
          NavigationDestination(icon: Badge(label: Text('${_cart.length}'), child: const Icon(Icons.shopping_cart_outlined)),
            selectedIcon: Badge(label: Text('${_cart.length}'), child: const Icon(Icons.shopping_cart)), label: 'السلة'),
        ]),
    ));
  }
}
