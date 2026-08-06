import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';

class QuestionApi {
  Future<List<dynamic>> getQuestions() async {
    final Response response =
    await ApiClient.dio.get('/questions');

    return response.data;
  }
}