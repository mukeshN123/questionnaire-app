class UserModel {
  final String phone;
  final String password;

  UserModel({
    required this.phone,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'phone': phone,
      'password': password,
    };
  }

  factory UserModel.fromJson(Map data) {
    return UserModel(
      phone: data['phone'],
      password: data['password'],
    );
  }
}