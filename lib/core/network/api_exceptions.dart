import 'package:clean_arch/core/network/api_error.dart';
import 'package:dio/dio.dart';

class ApiExceptions {
  static ApiError handleError(DioException error) {
    switch (error.type) {
      case DioException.connectionTimeout:
        return ApiError(message: "Lost Connection");
      case DioException.badResponse:
        return ApiError(message: error.toString());
      default:
        return ApiError(message: "something went wrong");
    }
  }
}
