 import 'package:freezed_annotation/freezed_annotation.dart';

part 'base_response.freezed.dart';
part 'base_response.g.dart';

@Freezed(genericArgumentFactories: true)
abstract class BaseResponse<T> with _$BaseResponse<T>{
  const BaseResponse._();
  const factory BaseResponse ({
    final int? statusCode,
    final String? reqId,
    final String? message,
    final T? data,
  }) = _BaseResponse;

  factory BaseResponse.fromJson(Map<String, dynamic> json,
      T Function(Object? json) fromJsonT)
  => _$BaseResponseFromJson<T>(json, fromJsonT);

  //bool get isSucceeded => statusCode == 1;
}