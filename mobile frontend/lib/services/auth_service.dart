import 'package:dio/dio.dart';
import '../config/api.dart';

class AuthService {
  final Dio _dio = Dio();

  AuthService() {
    _dio.options.baseUrl = ApiConfig.baseUrl;
  }

  Future<String?> login(String email, String password) async {
    try {
      final response = await _dio.post(ApiConfig.login, data: {
        'email': email,
        'password': password,
      });
      return response.data['token'];
    } catch (e) {
      rethrow;
    }
  }

  Future<void> register(Map<String, dynamic> data) async {
    try {
      await _dio.post(ApiConfig.register, data: data);
    } catch (e) {
      rethrow;
    }
  }
}
