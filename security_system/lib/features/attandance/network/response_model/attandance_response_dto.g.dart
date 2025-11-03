// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attandance_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttandanceResponseDto _$AttandanceResponseDtoFromJson(
  Map<String, dynamic> json,
) => _AttandanceResponseDto(
  workByDay:
      (json['workByDay'] as List<dynamic>?)
          ?.map((e) => WorkByDay.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  totalHoursByMonth: _toDouble(json['totalHoursByMonth']),
);

Map<String, dynamic> _$AttandanceResponseDtoToJson(
  _AttandanceResponseDto instance,
) => <String, dynamic>{
  'workByDay': instance.workByDay,
  'totalHoursByMonth': instance.totalHoursByMonth,
};

_WorkByDay _$WorkByDayFromJson(Map<String, dynamic> json) => _WorkByDay(
  day: json['day'] as String,
  totalWorkHours: _toDouble(json['totalWorkHours']),
);

Map<String, dynamic> _$WorkByDayToJson(_WorkByDay instance) =>
    <String, dynamic>{
      'day': instance.day,
      'totalWorkHours': instance.totalWorkHours,
    };
