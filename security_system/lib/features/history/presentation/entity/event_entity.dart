import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_entity.freezed.dart';

@freezed
abstract class EventEntity with _$EventEntity{
  const factory EventEntity({
    required String eventType,
    required String eventTime,
  }) = _ActiveHealthEntity;
}