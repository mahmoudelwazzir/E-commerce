import 'package:e_commerce_api_with_token/providers/cart_provider.dart';
import 'package:e_commerce_api_with_token/widgets/async_data_view.dart';
import 'package:e_commerce_api_with_token/widgets/cart_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<CartProvider>().getCartProvider();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Your Cart",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF123B63),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Consumer<CartProvider>(
        builder: (context, cartProvider, child) {
          final cartItems = cartProvider.cartModel?.data;
          return AsyncDataView(
            isLoading: cartProvider.isLoading || cartItems == null,
            errorMessage: cartProvider.errorMessage,
            isEmpty: cartItems == null || cartItems.isEmpty,
            emptyMessage: "Your cart is empty",
            onRetry: () => context.read<CartProvider>().getCartProvider(),
            builder: () => ListView.builder(
              itemCount: cartItems!.length,
              itemBuilder: (context, index) {
                return CartItem(cartItem: cartItems[index]);
              },
            ),
          );
        },
      ),
    );
  }
}
