import 'package:e_commerce_api_with_token/models/product_model.dart';
import 'package:e_commerce_api_with_token/providers/cart_provider.dart';
import 'package:e_commerce_api_with_token/widgets/network_product_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductItem extends StatelessWidget {
  final Data product;

  const ProductItem({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    var providerObject = context.read<CartProvider>();

    return Card(
      margin: const EdgeInsets.all(6),
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NetworkProductImage(
              imageUrl: product.image,
              width: double.infinity,
              height: 90,
              fallbackIconSize: 40,

            ),
            const SizedBox(height: 12),
            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF252B33),
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: Text(
                product.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.3,
                  color: Colors.grey.shade600,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "\$${product.price}",
                  style: const TextStyle(
                    color: Color(0xFF123B63),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                FilledButton.icon(
                  onPressed: () async {
                    try {
                      await providerObject.addCartProvider(
                        productId: product.id,
                        quantity: 1,
                      );
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Added Successfully")),
                      );
                    } catch (e) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Failed to add item: $e"),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.add_shopping_cart, size: 16),
                  label: const Text("Add"),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
