import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/product_provider.dart';

class CartItem extends StatelessWidget {
  final Product product;

  const CartItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: ListTile(
        leading: Image.network(
          product.image,
          width: 50,
          fit: BoxFit.cover,
        ),
        title: Text(product.name),
        subtitle: Text(
          "السعر: \$${product.price} × ${product.quantity}",
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ➕ ➖
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    provider.decreaseQuantity(product.id);
                  },
                ),
                Text("${product.quantity}"),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    provider.increaseQuantity(product.id);
                  },
                ),
              ],
            ),

            // ❌ حذف
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                provider.removeFromCart(product.id);
              },
            ),
          ],
        ),
      ),
    );
  }
}
