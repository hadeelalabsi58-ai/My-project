# تطبيق توصيل الطلبات

تطبيق توصيل طلبات بسيط مطوّر باستخدام Flutter وDart، ويغطي المتطلبات المحددة للمشروع.

## المتطلبات
- Flutter SDK (إصدار يدعم Dart 3.3 أو أحدث).
- Android Studio أو Visual Studio Code مع إضافات Flutter وDart.

## طريقة التشغيل
1. ثبّت Flutter وتأكد من إعداد Android SDK.
2. افتح مجلد المشروع في Android Studio أو VS Code.
3. نفّذ الأوامر التالية من مجلد المشروع:

```bash
flutter pub get
flutter run
```

## وظائف التطبيق
- عرض المنتجات.
- البحث عن المنتجات وتصفيتها حسب الفئة.
- إضافة المنتجات إلى سلة المشتريات.
- حذف المنتجات وتعديل الكميات.
- إتمام الطلب بإدخال الاسم ورقم الهاتف وعنوان التوصيل.
- عرض رقم الطلب وحالة الطلب.

## تنظيم المشروع
```text
lib/
  main.dart
  models/
    product.dart
    cart_item.dart
    order.dart
  services/
    product_service.dart
    order_service.dart
  widgets/
    product_card.dart
    cart_item_tile.dart
  screens/
    products_screen.dart
    cart_screen.dart
    checkout_screen.dart
    order_status_screen.dart
```

## مصدر البيانات
يستخدم المشروع بيانات تجريبية منظمة داخل `ProductService` لعدم توفر خادم API. تتم إدارة إنشاء الطلب محلياً داخل `OrderService`.

## صور الشاشات أو الفيديو
لم يتم تضمين صور فعلية أو فيديو مسجل؛ يجب التقاطها بعد تشغيل التطبيق على محاكي أو هاتف، وحفظها داخل مجلد `screenshots/`.
