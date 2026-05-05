import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/api.dart';

class DiagnosisService {
  final Dio _dio = Dio();
  final _storage = const FlutterSecureStorage();

  DiagnosisService() {
    _dio.options.baseUrl = ApiConfig.baseUrl;
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _storage.read(key: 'jwt_token');
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
    ));
  }

  Future<Map<String, dynamic>> submitDiagnosis(String imagePath) async {
    try {
      FormData formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(imagePath),
      });
      final response = await _dio.post(ApiConfig.diagnosis, data: formData);
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<dynamic>> getHistory() async {
    try {
      final response = await _dio.get(ApiConfig.diagnosisHistory);
      return response.data;
    } catch (e) {
      rethrow;
    }
  }
}
