import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:security_system/core/network/api_state.dart';
import 'package:security_system/features/attandance/network/attandance_api_service.dart';
import 'package:security_system/features/attandance/network/request_model/attandance_request_dto.dart';
import 'package:security_system/core/network/api_error_handler.dart';
import 'package:security_system/features/attandance/network/response_model/attandance_response_dto.dart';

part 'attandance_controller.g.dart';

@riverpod
class AttandanceController extends _$AttandanceController {
  AttandanceApiService get _attandanceApi => ref.read(attandanceAPIServiceProvider);

  @override
  Future<APIState?> build() async {
    return null;
  }

  Future<void> getAttandance(int userId, String month) async {
    try {
      final request = AttandanceRequestDto(userId: userId, month: month);
      final response = await _attandanceApi.getEventsByMonth(request);

      state = AsyncValue.data(APISuccessState(response.toEntity()));

    } on Exception catch (e) {
      state = AsyncValue.data(APIErrorState(APIErrorHandler.handleError(e)));
    }
  }
}
