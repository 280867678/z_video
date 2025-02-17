import 'package:dio/dio.dart';
import 'package:videodemo/http/http_method.dart';

class DioInstance {
  static DioInstance? _instance;

  DioInstance._internal();

  static DioInstance instance() {
    _instance ??= DioInstance._internal();
    return _instance!;
  }

  final Dio _dio = Dio();
  static const Duration _duration = Duration(seconds: 30);
  void initDio({
    String? httpMethod = HttpMethod.GET,
    required String baseUrl,
    Duration? connectTimeout = _duration,
    Duration? receiveTimeout = _duration,
    Duration? sendTimeout = _duration,
    ResponseType? responseType = ResponseType.json,
    String? contentType = Headers.jsonContentType,
  }) {
    _dio.options = BaseOptions(
      baseUrl: baseUrl,
      method: httpMethod,
      connectTimeout: connectTimeout,
      receiveTimeout: receiveTimeout,
      sendTimeout: sendTimeout,
      responseType: responseType,
      contentType: contentType,
    );
  }

  // get请求
  Future<Response> get(
      {required path,
      Map<String, dynamic>? param,
      Options? options,
      CancelToken? cancelToken}) {
    return _dio.get(path,
        queryParameters: param,
        options: options ??
            Options(
                method: HttpMethod.GET,
                receiveTimeout: _duration,
                sendTimeout: _duration),
        cancelToken: cancelToken);
  }

  // post请求
  Future<Response> post(
      {required String path,
      Object? data,
      Map<String, dynamic>? queryParameters,
      Options? options,
      CancelToken? cancelToken}) {
    return _dio.post(path,
        data: data,
        queryParameters: queryParameters,
        options: options ??
            Options(
                method: HttpMethod.POST,
                receiveTimeout: _duration,
                sendTimeout: _duration),
        cancelToken: cancelToken);
  }
}
