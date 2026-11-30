import 'package:dio/dio.dart';
import 'package:e_commerce_api_with_token/models/product_model.dart';

class ProductService {
  static Dio dio = Dio();
  static const String baseUrl = "https://e-shoppingapi.runasp.net/api";

  static Future<ProductModel> getProduct() async {
    try {
      Response response = await dio.get("$baseUrl/products");
      return ProductModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e);
    } catch (e) {
      throw Exception(e);
    }
  }
}
