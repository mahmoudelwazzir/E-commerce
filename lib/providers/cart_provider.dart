import 'package:e_commerce_api_with_token/models/cart_model.dart';
import 'package:e_commerce_api_with_token/services/cart_service.dart';
import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  CartModel? cartModel;
  bool isLoading = false;
  String? errorMessage;

  Future<void> getCartProvider() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      cartModel = await CartService.getCart();
    } catch (e) {
      errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _mutateAndRefresh(Future<void> Function() action) async {
    await action();
    await getCartProvider();
  }

  Future<void> addCartProvider({
    required int productId,
    required int quantity,
  }) {
    return _mutateAndRefresh(
      () => CartService.addCart(productId: productId, quantity: quantity),
    );
  }

  Future<void> updateCartProvider({
    required int cartItemId,
    required int quantity,
  }) {
    return _mutateAndRefresh(
      () => CartService.updateCart(cartItemId: cartItemId, quantity: quantity),
    );
  }

  Future<void> deleteCartProvider(int cartItemId) {
    return _mutateAndRefresh(() => CartService.deleteCart(cartItemId));
  }
}
