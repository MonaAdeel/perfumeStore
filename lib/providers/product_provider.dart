import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/dummy_data.dart';

class ProductProvider with ChangeNotifier {
  // 🧺 قائمة المنتجات الأساسية (يتم جلبها من ملف البيانات الوهمية)
  final List<Product> _products = dummyProducts;

  // 🛒 قائمة السلة
  final List<Product> _cart = [];

  // 📦 Getter للحصول على كل المنتجات
  List<Product> get products => [..._products];

  // 🛒 Getter للحصول على منتجات السلة
  List<Product> get cart => [..._cart];

  // ❤️ Getter للحصول على المنتجات المفضلة فقط
  List<Product> get favorites => _products.where((p) => p.isFavorite).toList();

  // 🔍 دالة لتصفية المنتجات حسب التصنيف
  List<Product> getByCategory(String category) {
    if (category == "الكل") return products;
    return _products.where((p) => p.category == category).toList();
  }

  // ❤️ إضافة أو إزالة من المفضلة باستخدام المعرف (ID)
  void toggleFavorite(String productId) {
    final index = _products.indexWhere((p) => p.id == productId);
    if (index >= 0) {
      _products[index].isFavorite = !_products[index].isFavorite;
      notifyListeners(); // تحديث الواجهات
    }
  }

  // 🛒 إضافة منتج إلى السلة
  void addToCart(Product product) {
    final index = _cart.indexWhere((p) => p.id == product.id);

    if (index >= 0) {
      // إذا كان المنتج موجوداً مسبقاً، نزيد الكمية فقط
      _cart[index].quantity++;
    } else {
      // إذا كان جديداً، نضيفه للسلة ونضمن أن الكمية تبدأ بـ 1
      product.quantity = 1;
      _cart.add(product);
    }
    notifyListeners();
  }

  // ❌ حذف منتج تماماً من السلة
  void removeFromCart(String productId) {
    _cart.removeWhere((p) => p.id == productId);
    notifyListeners();
  }

  // ➕ زيادة كمية منتج داخل السلة
  void increaseQuantity(String productId) {
    final index = _cart.indexWhere((p) => p.id == productId);
    if (index >= 0) {
      _cart[index].quantity++;
      notifyListeners();
    }
  }

  // ➖ تقليل كمية منتج داخل السلة
  void decreaseQuantity(String productId) {
    final index = _cart.indexWhere((p) => p.id == productId);

    if (index >= 0 && _cart[index].quantity > 1) {
      _cart[index].quantity--;
      notifyListeners();
    } else if (index >= 0 && _cart[index].quantity == 1) {
      // إذا كانت الكمية 1 وضغطنا ناقص، نقوم بحذف المنتج من السلة
      removeFromCart(productId);
    }
  }

  // 💰 حساب إجمالي سعر السلة
  double get totalPrice {
    double total = 0.0;
    for (var item in _cart) {
      total += item.price * item.quantity;
    }
    return total;
  }

  // 🧹 تفريغ السلة بالكامل (هذه الدالة التي كانت تسبب خطأ في شاشة السلة)
  void clearCart() {
    // نعيد ضبط كمية المنتجات إلى 1 قبل الحذف لضمان نظافة البيانات
    for (var item in _cart) {
      item.quantity = 1;
    }
    _cart.clear();
    notifyListeners();
  }

  // 🔢 عدد المنتجات الفريدة في السلة
  int get cartCount => _cart.length;
}
