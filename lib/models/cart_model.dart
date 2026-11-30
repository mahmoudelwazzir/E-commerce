class CartModel {
  final bool status;
  final String message;
  final List<Data> data;
  CartModel({required this.status, required this.message, required this.data});

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final rawList = json['data'];
    return CartModel(
      status: json['status'] == true,
      message: json['message']?.toString() ?? '',
      data: rawList is List
          ? rawList
              .map(
                (e) => Data(
                  id: e['id'],
                  productId: e['productId'],
                  productName: e['productName'] ?? '',
                  price: e['price'] ?? 0,
                  image: e['image'] ?? '',
                  description: e['description'] ?? '',
                  quantity: e['quantity'] ?? 1,
                ),
              )
              .toList()
          : [],
    );
  }
}

class Data {
  final int id;
  final int productId;
  final String productName;
  final num price;
  final String image;
  final String description;
  final int quantity;
  Data({
    required this.id,
    required this.productId,
    required this.productName,
    required this.price,
    required this.image,
    required this.description,
    required this.quantity,
  });
}
