import 'package:dio/dio.dart';
import 'package:veconnect/core/network/response_model/base_response.dart';
import 'package:veconnect/generated/l10n.dart';

class APIErrorHandler {
  static String handleError(Exception error) {
    String errorMessage = S.current.defaultErrorMessage;

    if (error is DioException) {
      if (error.response?.data is Map<String, dynamic>) {
        final data = error.response?.data as Map<String, dynamic>;
        final message = data['message'] as String ?? "";
        final errorDetail = data['error'] as String ?? "";
        if (errorDetail.isEmpty) {
          return message;
        } else {
          return errorDetail;
        }
      }
      if (error.response?.statusMessage != null) {
        errorMessage = error.response?.statusMessage ?? errorMessage;
      } else {
        errorMessage = error.message ?? errorMessage;
      }
    } else {
      errorMessage = S.current.unknownError + "(" + error.toString() + ')';
    }
    return errorMessage;
  }
}