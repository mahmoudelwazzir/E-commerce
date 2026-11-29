class AuthModel {
  bool status;
  String message;
  Map? data;

  AuthModel({required this.data, required this.message, required this.status});

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      data: json['data'],
      message: json['message'],
      status: json['status'],
    );
  }
}
