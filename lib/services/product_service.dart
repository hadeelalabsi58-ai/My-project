import '../models/product.dart';

class ProductService {
  // بيانات تجريبية منظمة، ويمكن استبدالها لاحقاً بطلبات API.
  static const List<Product> products = [
    Product(id: 1, name: 'وجبة برجر', description: 'برجر لحم مع الخضروات والجبن', price: 1800, category: 'وجبات', emoji: '🍔'),
    Product(id: 2, name: 'بيتزا بالخضار', description: 'بيتزا طازجة بالخضروات والجبن', price: 2500, category: 'وجبات', emoji: '🍕'),
    Product(id: 3, name: 'ساندويتش دجاج', description: 'دجاج مشوي مع الصلصة', price: 1500, category: 'وجبات', emoji: '🥪'),
    Product(id: 4, name: 'عصير برتقال', description: 'عصير برتقال طبيعي', price: 700, category: 'مشروبات', emoji: '🍊'),
    Product(id: 5, name: 'قهوة', description: 'قهوة ساخنة', price: 900, category: 'مشروبات', emoji: '☕'),
    Product(id: 6, name: 'مياه', description: 'مياه معدنية', price: 300, category: 'مشروبات', emoji: '💧'),
  ];

  List<Product> getProducts({String search = '', String category = 'الكل'}) {
    return products.where((product) {
      final matchesSearch = product.name.contains(search.trim()) ||
          product.description.contains(search.trim());
      final matchesCategory = category == 'الكل' || product.category == category;
      return matchesSearch && matchesCategory;
    }).toList();
  }
}
