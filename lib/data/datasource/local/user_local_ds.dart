import 'package:hive/hive.dart';

class UserLocalDataSource {
  static const boxName = 'user';

  Box get box => Hive.box(boxName);

  Future<void> saveUser(String phone) async {
    await box.put('phone', phone);
  }

  String? getUser() {
    return box.get('phone');
  }

  Future<void> logout() async {
    await box.clear();
  }

  bool isLoggedIn() {
    return box.get('phone') != null;
  }
}