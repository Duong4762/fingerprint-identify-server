// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attandance_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttandanceRequestDto _$AttandanceRequestDtoFromJson(
  Map<String, dynamic> json,
) => _AttandanceRequestDto(
  userId: (json['userId'] as num).toInt(),
  month: json['month'] as String,
);

Map<String, dynamic> _$AttandanceRequestDtoToJson(
  _AttandanceRequestDto instance,
) => <String, dynamic>{'userId': instance.userId, 'month': instance.month};
