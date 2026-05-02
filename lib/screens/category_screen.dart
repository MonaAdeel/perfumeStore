import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../widgets/product_card.dart';

class CategoryScreen extends StatelessWidget {
  final String categoryName;

  const CategoryScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);
    // الآن سيبحث عن المسمى الإنجليزي (MEN, WOMEN...) وسيجده فوراً
    final products = provider.getByCategory(categoryName);

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // خلفية سوداء فخمة
      appBar: AppBar(
        title: Text("$categoryName COLLECTION"), // عنوان إنجليزي فخم
        centerTitle: true,
      ),
      body: products.isEmpty
          ? const Center(
              child: Text(
                "No perfumes found in this category yet.",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.72,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return ProductCard(product: products[index]);
              },
            ),
    );
  }
}
