class ProductModel {
  bool status;
  String message;
  List<Data> data;

  ProductModel({
    required this.data,
    required this.message,
    required this.status,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final rawList = json['data'];
    return ProductModel(
      data: rawList is List
          ? rawList
              .map(
                (e) => Data(
                  id: e['id'],
                  name: e['name'] ?? '',
                  price: e['price'] ?? 0,
                  image: e['image'] ?? '',
                  description: e['description'] ?? '',
                ),
              )
              .toList()
          : [],
      message: json['message']?.toString() ?? '',
      status: json['status'] == true,
    );
  }
}

class Data {
  final int id;
  final String name;
  final num price;
  final String image;
  final String description;

  Data({
    required this.description,
    required this.id,
    required this.image,
    required this.name,
    required this.price,
  });
}
