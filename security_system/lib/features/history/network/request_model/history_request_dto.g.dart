// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HistoryRequestDto _$HistoryRequestDtoFromJson(Map<String, dynamic> json) =>
    _HistoryRequestDto(
      userId: (json['userId'] as num).toInt(),
      date: json['date'] as String,
    );

Map<String, dynamic> _$HistoryRequestDtoToJson(_HistoryRequestDto instance) =>
    <String, dynamic>{'userId': instance.userId, 'date': instance.date};
