import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:security_system/core/network/api_state.dart';
import 'package:security_system/core/network/api_error_handler.dart';
import 'package:security_system/features/auth/network/auth_api_service.dart';
import 'package:security_system/features/auth/network/response_model/login_response.dart';
import 'package:security_system/features/auth/network/request_model/login_request.dart';

part 'login_controller.g.dart';

@riverpod
class LoginController extends _$LoginController {
  AuthAPIService get _authApi => ref.read(authAPIServiceProvider);

  @override
  Future<APIState?> build() async {
    return null;
  }

  Future<void> login(String? email, String? password) async {
    state = const AsyncValue.loading();
    final request = LoginRequest(email: email,password: password);
    try {
      final response = await _authApi.login(request);

      state = AsyncValue.data(APISuccessState<LoginResponse>(response));
    } on Exception catch (error) {
      state = AsyncValue.data(APIErrorState(APIErrorHandler.handleError(error)));
    }
  }
  void reset() {
    state = const AsyncData(null);
  }
}