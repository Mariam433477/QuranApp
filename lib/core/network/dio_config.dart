
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

class DioConfig{
  DioConfig._();
  static final Duration _timeOut=Duration(seconds: 30);

  static Dio getDio(){
    Dio dio=Dio()
    // ..options.baseUrl=ApiConstants.baseUrl
        ..options.responseType=ResponseType.json
        ..options.connectTimeout=_timeOut
        ..options.receiveTimeout=_timeOut
    ..options.headers={
      'Content-Type': 'application/json',
      'Accept':'application/json'
    }..interceptors.addAll([AuthInterceptor(),LogInterceptor(requestBody: true,responseBody: true)]);
    return dio;
  }
}

class AuthInterceptor extends InterceptorsWrapper{
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
// String token='';
//    if(options.path!=ApiConstants.loginEndpoint){
//      options.headers={'Authorization':'Bearer $token'};
// }
   handler.next(options);
//   print("Request to: ${options.path}");
//   super.onRequest(options, handler);

  }
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    debugPrint('Response from: ${response.requestOptions.path} with status code: ${response.statusCode}');
  
    super.onResponse(response, handler);
  }
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    debugPrint('Error from: ${err.requestOptions.path} with status code: ${err.message}');
  
    super.onError(err, handler);
  }
}
/*
-LoInterceptor => dio
-RetryInterceptor => external package
-PrettyDioLogger => external package
-Custom Interceptor => create your own


 */