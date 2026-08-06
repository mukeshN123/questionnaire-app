import 'package:dio/dio.dart';
import 'package:questionnaire/App/constants/api_constants.dart';
import '../../../core/network/api_client.dart';

class AuthApi {

  Future<List<dynamic>> getUsers() async {
    final response = await ApiClient.dio.get(ApiConstants.users);

    return response.data;
  }

  Future<Response> register(
      Map<String, dynamic> body,
      ) async {
    return ApiClient.dio.post(
      ApiConstants.users,
      data: body,
    );
  }
}