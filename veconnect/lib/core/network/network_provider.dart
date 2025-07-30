import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/src/adapters/io_adapter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veconnect/core/data/sharepref/app_share_pref.dart';

import 'package:veconnect/core/provider/providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'network_provider.g.dart';

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final appPreference = ref.read(appSharePrefProvider);
  var tokenUser = appPreference.getString(key: AppSharePrefKey.tokenUser);
  Dio dio = Dio(
      BaseOptions(
          baseUrl: dotenv.env['BASE_URL_DEV'] ?? "",
        headers: {
          'Content-Type': 'application/json', // TODO: add device info
        }
      )
  )
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          options.connectTimeout = const Duration(minutes: 3);
          options.receiveTimeout = const Duration(minutes: 3);
          if (tokenUser != null) options.headers['token'] = tokenUser;
          handler.next(options);
        },
      ),
    )
    ..httpClientAdapter = IOHttpClientAdapter( // for development env
      createHttpClient: () {
        HttpClient client = HttpClient();
        client.badCertificateCallback =
            (X509Certificate cert, String host, int port) => true;
        return client;
      },
    )
    ..interceptors
        .add(LogInterceptor(request: true, requestBody: true, requestHeader: true, responseBody: true, error: true));

  return dio;
}
