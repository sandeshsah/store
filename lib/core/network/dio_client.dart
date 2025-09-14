import 'package:dio/dio.dart';
import 'package:store/core/network/api_endpoints.dart';


class DioClient {
  final Dio dio;

  DioClient()
  :dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {"Content-Type": "application/json"},
      ),
  );

  Future<void> getProducts() async {
    try {
      final response = await dio.get(ApiEndpoints.products);
      print(response.data);
    } catch (e) {
      print("Error: $e");
    }
  }
}