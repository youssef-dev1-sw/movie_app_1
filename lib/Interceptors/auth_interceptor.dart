import 'package:dio/dio.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_app_1/auth/refresh_token/providers/refresh_provider.dart';
import 'package:movie_app_1/local/storage_token.dart';

class AuthInterceptor extends Interceptor {
  final Ref ref;
  final StorageToken storage;
  final Dio dio;

  AuthInterceptor({
    required this.ref,
    required this.storage,
    required this.dio,
  });
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final oldAccecToken = await storage.getAccecToken();
      print(
        'TOKEN EXISTS: ${oldAccecToken != null && oldAccecToken.isNotEmpty}',
      );
      print('REQUEST URL: ${options.uri}');

      if (oldAccecToken != null) {
        options.headers['Authorization'] = 'Bearer $oldAccecToken';
      }
      handler.next(options);
    } catch (e) {
      handler.reject(DioException(requestOptions: options, error: e));
    }
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    print('STATUS: ${err.response?.statusCode}');
    print('SERVER MESSAGE: ${err.response?.data}');
    if (err.response?.statusCode != 401) {
      handler.next(err);
      return;
    }
    try {
      final newTokens = await ref
          .read(refreshNotifierProvider.notifier)
          .refreshItNow();
      final options = err.requestOptions;
      options.headers['Authorization'] = 'Bearer ${newTokens!.access_token}';

      options.extra['retried'] = true;

      // نعيد إرسال الطلب
      final response = await dio.fetch(options);

      handler.resolve(response);
    } catch (e) {
      print('REFRESH FAILED: $e');
      handler.next(err);
        
    }
  }
}
