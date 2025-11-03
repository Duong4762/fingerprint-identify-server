import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:security_system/features/attandance/presentation/entity/attandance_entity.dart';

part 'attandance_response_dto.freezed.dart';
part 'attandance_response_dto.g.dart';

double _toDouble(Object? v, [double fallback = 0]) =>
    v is num ? v.toDouble() : fallback;

@freezed
abstract class AttandanceResponseDto with _$AttandanceResponseDto {
  const factory AttandanceResponseDto({
    @JsonKey(name: 'workByDay', defaultValue: <WorkByDay>[])
    required List<WorkByDay> workByDay,

    @JsonKey(name: 'totalHoursByMonth', fromJson: _toDouble)
    required double totalHoursByMonth,
  }) = _AttandanceResponseDto;

  factory AttandanceResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AttandanceResponseDtoFromJson(json);
}

@freezed
abstract class WorkByDay with _$WorkByDay {
  const factory WorkByDay({
    @JsonKey(name: 'day') required String day,
    @JsonKey(name: 'totalWorkHours', fromJson: _toDouble)
    required double totalWorkHours,
  }) = _WorkByDay;

  factory WorkByDay.fromJson(Map<String, dynamic> json) =>
      _$WorkByDayFromJson(json);
}

extension WorkByDayX on WorkByDay {
  WorkByDayEntity toEntity() => WorkByDayEntity(
    day: day,
    totalWorkHours: totalWorkHours,
  );
}

extension AttandanceResponseDtoX on AttandanceResponseDto {
  AttandanceEntity toEntity() => AttandanceEntity(
    workByDay: workByDay.map((e) => e.toEntity()).toList(),
    totalHoursByMonth: totalHoursByMonth,
  );
}
