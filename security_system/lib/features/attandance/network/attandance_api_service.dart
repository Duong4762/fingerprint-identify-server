import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:security_system/core/network/network_provider.dart';
import 'package:security_system/features/attandance/network/request_model/attandance_request_dto.dart';
import 'package:security_system/features/attandance/network/response_model/attandance_response_dto.dart';

part 'attandance_api_service.g.dart';

@RestApi()
abstract class AttandanceApiService {
  factory AttandanceApiService(Dio dio) = _AttandanceApiService;

  @GET("/api/events/by-month")
  Future<AttandanceResponseDto> getEventsByMonth(@Queries() AttandanceRequestDto request);
}

@riverpod
AttandanceApiService attandanceAPIService(Ref ref){
  final dio = ref.read(dioProvider);
  return AttandanceApiService(dio);
}