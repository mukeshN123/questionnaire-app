import 'package:questionnaire/data/datasource/local/user_local_ds.dart';
import 'package:questionnaire/data/datasource/remote/auth_api.dart';

class AuthRepository {
  final AuthApi api;
  final UserLocalDataSource localDS;

  AuthRepository({
    required this.api,
    required this.localDS,
  });

  Future<bool> register({
    required String phone,
    required String password,
  }) async {

    final users = await api.getUsers();

    final exists = users.any(
          (e) => e['phone'] == phone,
    );

    if (exists) {
      return false;
    }

    await api.register({
      "phone": phone,
      "password": password,
    });

    return true;
  }

  Future<bool> login({
    required String phone,
    required String password,
  }) async {

    final users = await api.getUsers();

    try {
      final user = users.firstWhere(
            (e) =>
        e['phone'] == phone &&
            e['password'] == password,
      );

      await localDS.saveUser(
        user['id'],
      );

      return true;
    } catch (_) {
      return false;
    }
  }

  bool isLoggedIn() {
    return localDS.getUser() != null;
  }

  Future<void> logout() async {
    await localDS.logout();
  }
}