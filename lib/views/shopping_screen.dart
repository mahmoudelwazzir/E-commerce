import 'package:e_commerce_api_with_token/providers/product_provider.dart';
import 'package:e_commerce_api_with_token/views/cart_screen.dart';
import 'package:e_commerce_api_with_token/widgets/async_data_view.dart';
import 'package:e_commerce_api_with_token/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});

  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final provider = context.read<ProductProvider>();
      if (provider.productModel == null) {
        provider.getProductProvider();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Shopping",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF123B63),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
            },
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, child) {
          final products = productProvider.productModel?.data;
          return AsyncDataView(
            isLoading: productProvider.isLoading || products == null,
            errorMessage: productProvider.errorMessage,
            isEmpty: products == null || products.isEmpty,
            emptyMessage: "No products available",
            onRetry: () => context.read<ProductProvider>().getProductProvider(),
            builder: () => GridView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: products!.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 5,
                mainAxisSpacing: 5,
                childAspectRatio: 0.65,
              ),
              itemBuilder: (context, index) {
                return ProductItem(product: products[index]);
              },
            ),
          );
        },
      ),
    );
  }
}
