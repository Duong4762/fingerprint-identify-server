import 'package:dio/dio.dart';

class APIErrorHandler {
  static String handleError(Exception error) {
    String errorMessage = "Ứng dụng đang tạm dừng, bạn vui lòng thử lại sau.";

    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          errorMessage = "Kết nối mạng quá lâu, vui lòng thử lại sau.";
          break;
        case DioExceptionType.receiveTimeout:
          errorMessage = "Phản hồi từ máy chủ quá lâu, vui lòng thử lại sau.";
          break;
        case DioExceptionType.sendTimeout:
          errorMessage = "Gửi yêu cầu đến máy chủ quá lâu, vui lòng thử lại sau.";
          break;
        case DioExceptionType.badCertificate:
          errorMessage = "Chứng chỉ bảo mật không hợp lệ.";
          break;
        default:
          if (error.response?.data is Map<String, dynamic>) {
            final data = error.response?.data as Map<String, dynamic>;
            final errorDetail = data['error']?.toString();
            final message = data['message']?.toString();

            if (errorDetail != null && errorDetail.isNotEmpty) {
              errorMessage = errorDetail;
            } else if (message != null && message.isNotEmpty) {
              errorMessage = message;
            }
          }
          else if (error.response?.statusMessage != null &&
              error.response!.statusMessage!.isNotEmpty) {
            errorMessage = error.response!.statusMessage!;
          }
          else if (error.message != null && error.message!.isNotEmpty) {
            errorMessage = error.message!;
          }
          break;
      }
    } else {
      errorMessage = "(${error.toString()})";
    }

    return errorMessage;
  }
}
