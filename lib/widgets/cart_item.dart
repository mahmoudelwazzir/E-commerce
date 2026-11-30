import 'package:e_commerce_api_with_token/models/cart_model.dart';
import 'package:e_commerce_api_with_token/providers/cart_provider.dart';
import 'package:e_commerce_api_with_token/widgets/network_product_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartItem extends StatelessWidget {
  final Data cartItem;
  const CartItem({super.key, required this.cartItem});

  @override
  Widget build(BuildContext context) {
    var providerObject = context.read<CartProvider>();
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: NetworkProductImage(
          imageUrl: cartItem.image,
          width: 72,
          height: 78,
        ),
        title: Text(
          cartItem.productName,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
            color: Color(0xFF252B33),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            "\$${cartItem.price}",
            style: const TextStyle(
              color: Color(0xFF123B63),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints.tightFor(
                      width: 32,
                      height: 34,
                    ),
                    onPressed: () {
                      if (cartItem.quantity > 1) {
                        providerObject.updateCartProvider(
                          cartItemId: cartItem.id,
                          quantity: cartItem.quantity - 1,
                        );
                      }
                    },
                    icon: const Icon(Icons.remove, size: 16),
                  ),
                  Text(
                    "${cartItem.quantity}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints.tightFor(
                      width: 32,
                      height: 34,
                    ),
                    onPressed: () {
                      providerObject.updateCartProvider(
                        cartItemId: cartItem.id,
                        quantity: cartItem.quantity + 1,
                      );
                    },
                    icon: const Icon(Icons.add, size: 16),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            IconButton(
              visualDensity: VisualDensity.compact,
              constraints: const BoxConstraints.tightFor(width: 34, height: 34),
              onPressed: () {
                providerObject.deleteCartProvider(cartItem.id);
              },
              icon: const Icon(
                Icons.delete_outline,
                color: Colors.red,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
