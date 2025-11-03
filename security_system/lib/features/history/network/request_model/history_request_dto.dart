import 'package:freezed_annotation/freezed_annotation.dart';

part 'history_request_dto.freezed.dart';
part 'history_request_dto.g.dart';

@freezed
abstract class HistoryRequestDto with _$HistoryRequestDto {
  const factory HistoryRequestDto({
    @JsonKey(name: 'userId') required int userId,
    @JsonKey(name: 'date') required String date,
  }) = _HistoryRequestDto;

  factory HistoryRequestDto.fromJson(Map<String, dynamic> json) => _$HistoryRequestDtoFromJson(json);
}
