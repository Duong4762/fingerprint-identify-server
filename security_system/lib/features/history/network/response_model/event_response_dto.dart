import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:security_system/core/extension/extension.dart';
import 'package:security_system/features/history/presentation/entity/event_entity.dart';

part 'event_response_dto.freezed.dart';
part 'event_response_dto.g.dart';

@freezed
abstract class EventResponseDto with _$EventResponseDto {
  const factory EventResponseDto({
    required String eventType,
    required String eventTime,
  }) = _EventResponseDto;

  factory EventResponseDto.fromJson(Map<String, dynamic> json)
  => _$EventResponseDtoFromJson(json);
}

extension EventResponseDtolX on EventResponseDto {
  EventEntity toEntity() => EventEntity(
    eventType: eventType,
    eventTime: eventTime.toVnDateTimeString(),
  );
}