import 'package:freezed_annotation/freezed_annotation.dart';

part 'attandance_entity.freezed.dart';

@freezed
abstract class AttandanceEntity with _$AttandanceEntity{
  const factory AttandanceEntity({
    required List<WorkByDayEntity> workByDay,
    required double totalHoursByMonth,
  }) = _AttandanceEntity;
}

@freezed
abstract class WorkByDayEntity with _$WorkByDayEntity{
  const factory WorkByDayEntity({
    required String day,
    required double totalWorkHours,
}) = _WorkByDayEntity;
}