import 'package:e_commerce_api_with_token/models/product_model.dart';
import 'package:e_commerce_api_with_token/services/product_service.dart';
import 'package:flutter/material.dart';

class ProductProvider extends ChangeNotifier {
  ProductModel? productModel;
  bool isLoading = false;
  String? errorMessage;

  Future<void> getProductProvider() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      productModel = await ProductService.getProduct();
    } catch (e) {
      errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
