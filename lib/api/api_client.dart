import 'package:dio/dio.dart';
import 'package:module_2_home_task/api/client.dart';

class ApiClient {
  static final ApiClient _apiClient = ApiClient._create();
  final Dio _dio = Dio();

  factory ApiClient() {
    return _apiClient;
  }


  ApiClient._create() {
    // config your dio headers globally
    _dio.options
      ..connectTimeout = 3000
      ..receiveTimeout = 5000
      ..sendTimeout = 10000;

    _dio.interceptors.addAll(
      [
        CustomInterceptors(),
        LogInterceptor(
          requestBody: true,
          responseBody: true,
        ),
      ],
    );
  }

  RestClient provideRestClient() => RestClient(_dio);
}

class CustomInterceptors extends InterceptorsWrapper {
  @override
  Future onRequest(RequestOptions options) {
    print("REQUEST[${options?.method}] => PATH: ${options?.path}");
    return super.onRequest(options);
  }

  @override
  Future onResponse(Response response) {
    print("RESPONSE[${response?.statusCode}] => "
        "PATH: ${response?.request?.path}");
    print("BODY =>  ${response?.data}");
    return super.onResponse(response);
  }

  @override
  Future onError(DioError err) {
    print("ERROR[${err?.response?.statusCode}] => PATH: ${err?.request?.path}");
    return super.onError(err);
  }
}