import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:security_system/core/network/network_provider.dart';
import 'package:security_system/features/auth/network/request_model/login_request.dart';
import 'package:security_system/features/auth/network/response_model/login_response.dart';

part 'auth_api_service.g.dart';

@RestApi()
abstract class AuthAPIService {
  factory AuthAPIService(Dio dio) = _AuthAPIService;

  @POST("/api/users/login")
  Future<LoginResponse> login(@Body() LoginRequest request);
}

@riverpod
AuthAPIService authAPIService(Ref ref){
  final dio = ref.read(dioProvider);
  return AuthAPIService(dio);
}