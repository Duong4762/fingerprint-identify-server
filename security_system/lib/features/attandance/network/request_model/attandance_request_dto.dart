import 'package:freezed_annotation/freezed_annotation.dart';

part 'attandance_request_dto.freezed.dart';
part 'attandance_request_dto.g.dart';

@freezed
abstract class AttandanceRequestDto with _$AttandanceRequestDto {
  const factory AttandanceRequestDto({
    @JsonKey(name: 'userId') required int userId,
    @JsonKey(name: 'month') required String month,
  }) = _AttandanceRequestDto;

  factory AttandanceRequestDto.fromJson(Map<String, dynamic> json) => _$AttandanceRequestDtoFromJson(json);
}
