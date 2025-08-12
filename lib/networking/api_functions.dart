import 'package:bvg_transport/utils/functions.dart';
import 'package:dio/dio.dart';
import 'package:bvg_transport/networking/API_constants.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;

  late final Dio _dio;

  ApiService._internal() {
    _dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));
  }
  Future<Response?> get(String url) async {
    try {
      final response = await _dio.get(url);
      logApiResponse(
        method: "GET",
        url: url,
        statusCode: response.statusCode,
        requestParams: null,
        response: response.data,
        error: null,
      );
      return response;
    } on DioException catch (e) {
      logApiResponse(
        method: "GET",
        url: url,
        statusCode: e.response?.statusCode,
        requestParams: null,
        response: null,
        error: e.message,
      );
      return e.response;
    }
  }

  Future<Response?> post(String url, {Map<String, dynamic>? params}) async {
    try {
      final response = await _dio.post(url, data: params ?? {});
      logApiResponse(
        method: "POST",
        url: url,
        statusCode: response.statusCode,
        requestParams: params,
        response: response.data,
        error: null,
      );
      return response;
    } on DioException catch (e) {
      logApiResponse(
        method: "POST",
        url: url,
        statusCode: e.response?.statusCode,
        requestParams: params,
        response: null,
        error: e.message,
      );
      return e.response;
    }
  }

  Future<Response?> formPost(String url, FormData formData) async {
    try {
      final response = await _dio.post(url, data: formData);
      logApiResponse(
        method: "FORM_POST",
        url: url,
        statusCode: response.statusCode,
        requestParams: formData,
        response: response.data,
        error: null,
      );
      return response;
    } on DioException catch (e) {
      logApiResponse(
        method: "FORM_POST",
        url: url,
        statusCode: e.response?.statusCode,
        requestParams: formData,
        response: null,
        error: e.message,
      );
      return e.response;
    }
  }

  Future<Response?> delete(String url, {Map<String, dynamic>? params}) async {
    try {
      final response = await _dio.delete(url, data: params);
      logApiResponse(
        method: "DELETE",
        url: url,
        statusCode: response.statusCode,
        requestParams: params,
        response: response.data,
        error: null,
      );
      return response;
    } on DioException catch (e) {
      logApiResponse(
        method: "DELETE",
        url: url,
        statusCode: e.response?.statusCode,
        requestParams: params,
        response: null,
        error: e.message,
      );
      return e.response;
    }
  }

  Future<Response?> put(String url, {Map<String, dynamic>? params}) async {
    try {
      final response = await _dio.put(url, data: params ?? {});
      logApiResponse(
        method: "PUT",
        url: url,
        statusCode: response.statusCode,
        requestParams: params,
        response: response.data,
        error: null,
      );
      return response;
    } on DioException catch (e) {
      logApiResponse(
        method: "PUT",
        url: url,
        statusCode: e.response?.statusCode,
        requestParams: params,
        response: null,
        error: e.message,
      );
      return e.response;
    }
  }
}
