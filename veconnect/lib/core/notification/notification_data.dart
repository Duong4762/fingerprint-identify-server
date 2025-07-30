import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_data.freezed.dart';

@freezed
abstract class NotificationData with _$NotificationData {
  factory NotificationData(
      {@Default(0) int? id,
      @Default('') String? title,
      @Default('') String? content,
      DateTime? timeNotification}) = NotificationDataDefault;
}
