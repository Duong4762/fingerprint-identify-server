import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:security_system/core/network/api_state.dart';
import 'package:security_system/features/history/network/history_api_service.dart';
import 'package:security_system/features/history/network/request_model/history_request_dto.dart';
import 'package:security_system/core/network/api_error_handler.dart';
import 'package:security_system/features/history/network/response_model/event_response_dto.dart';

part 'history_controller.g.dart';

@riverpod
class HistoryController extends _$HistoryController {
  HistoryAPIService get _historyApi => ref.read(historyAPIServiceProvider);

  @override
  Future<APIState?> build() async {
    return null;
  }

  Future<void> getHistory(int userId, String date) async {
    try {
      final request = HistoryRequestDto(userId: userId, date: date);
      final response = await _historyApi.getEventsByDay(request);

      state = AsyncValue.data(APISuccessState(response.map((e) => e.toEntity()).toList()));

    } on Exception catch (e) {
      state = AsyncValue.data(APIErrorState(APIErrorHandler.handleError(e)));
    }
  }
}
