// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventResponseDto _$EventResponseDtoFromJson(Map<String, dynamic> json) =>
    _EventResponseDto(
      eventType: json['eventType'] as String,
      eventTime: json['eventTime'] as String,
    );

Map<String, dynamic> _$EventResponseDtoToJson(_EventResponseDto instance) =>
    <String, dynamic>{
      'eventType': instance.eventType,
      'eventTime': instance.eventTime,
    };
