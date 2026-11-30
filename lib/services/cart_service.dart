import 'package:dio/dio.dart';
import 'package:e_commerce_api_with_token/models/cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static Dio dio = Dio();
  static const String baseUrl = "https://e-shoppingapi.runasp.net/api";

  static Future<Options> _authOptions() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String? token = preferences.getString('token');
    return Options(headers: {"Authorization": "Bearer $token"});
  }

  static CartModel _parseCartResponse(dynamic data) {
    if (data is Map) {
      return CartModel.fromJson(Map<String, dynamic>.from(data));
    }
    return CartModel(status: true, message: '', data: []);
  }

  static Future<CartModel> _executeCartRequest(
    Future<Response> Function(Options options) request,
  ) async {
    try {
      final options = await _authOptions();
      final response = await request(options);
      return _parseCartResponse(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<CartModel> getCart() {
    return _executeCartRequest(
      (options) => dio.get('$baseUrl/cart', options: options),
    );
  }

  static Future<CartModel> addCart({
    required int productId,
    required int quantity,
  }) {
    return _executeCartRequest(
      (options) => dio.post(
        '$baseUrl/cart',
        data: {"productId": productId, "quantity": quantity},
        options: options,
      ),
    );
  }

  static Future<CartModel> updateCart({
    required int cartItemId,
    required int quantity,
  }) {
    return _executeCartRequest(
      (options) => dio.put(
        '$baseUrl/cart/$cartItemId',
        data: {"quantity": quantity},
        options: options,
      ),
    );
  }

  static Future<CartModel> deleteCart(int cartItemId) {
    return _executeCartRequest(
      (options) => dio.delete('$baseUrl/cart/$cartItemId', options: options),
    );
  }
}
