import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:security_system/core/network/network_provider.dart';
import 'package:security_system/features/history/network/request_model/history_request_dto.dart';
import 'package:security_system/features/history/network/response_model/event_response_dto.dart';

part 'history_api_service.g.dart';

@RestApi()
abstract class HistoryAPIService {
  factory HistoryAPIService(Dio dio) = _HistoryAPIService;

  @GET("/api/events/by-day")
  Future<List<EventResponseDto>> getEventsByDay(@Queries(encoded: true) HistoryRequestDto request);
}

@riverpod
HistoryAPIService historyAPIService(Ref ref){
  final dio = ref.read(dioProvider);
  return HistoryAPIService(dio);
}