// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attandance_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttandanceRequestDto {

@JsonKey(name: 'userId') int get userId;@JsonKey(name: 'month') String get month;
/// Create a copy of AttandanceRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttandanceRequestDtoCopyWith<AttandanceRequestDto> get copyWith => _$AttandanceRequestDtoCopyWithImpl<AttandanceRequestDto>(this as AttandanceRequestDto, _$identity);

  /// Serializes this AttandanceRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttandanceRequestDto&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.month, month) || other.month == month));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,month);

@override
String toString() {
  return 'AttandanceRequestDto(userId: $userId, month: $month)';
}


}

/// @nodoc
abstract mixin class $AttandanceRequestDtoCopyWith<$Res>  {
  factory $AttandanceRequestDtoCopyWith(AttandanceRequestDto value, $Res Function(AttandanceRequestDto) _then) = _$AttandanceRequestDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'userId') int userId,@JsonKey(name: 'month') String month
});




}
/// @nodoc
class _$AttandanceRequestDtoCopyWithImpl<$Res>
    implements $AttandanceRequestDtoCopyWith<$Res> {
  _$AttandanceRequestDtoCopyWithImpl(this._self, this._then);

  final AttandanceRequestDto _self;
  final $Res Function(AttandanceRequestDto) _then;

/// Create a copy of AttandanceRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? month = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AttandanceRequestDto].
extension AttandanceRequestDtoPatterns on AttandanceRequestDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttandanceRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttandanceRequestDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttandanceRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _AttandanceRequestDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttandanceRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _AttandanceRequestDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'userId')  int userId, @JsonKey(name: 'month')  String month)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttandanceRequestDto() when $default != null:
return $default(_that.userId,_that.month);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'userId')  int userId, @JsonKey(name: 'month')  String month)  $default,) {final _that = this;
switch (_that) {
case _AttandanceRequestDto():
return $default(_that.userId,_that.month);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'userId')  int userId, @JsonKey(name: 'month')  String month)?  $default,) {final _that = this;
switch (_that) {
case _AttandanceRequestDto() when $default != null:
return $default(_that.userId,_that.month);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttandanceRequestDto implements AttandanceRequestDto {
  const _AttandanceRequestDto({@JsonKey(name: 'userId') required this.userId, @JsonKey(name: 'month') required this.month});
  factory _AttandanceRequestDto.fromJson(Map<String, dynamic> json) => _$AttandanceRequestDtoFromJson(json);

@override@JsonKey(name: 'userId') final  int userId;
@override@JsonKey(name: 'month') final  String month;

/// Create a copy of AttandanceRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttandanceRequestDtoCopyWith<_AttandanceRequestDto> get copyWith => __$AttandanceRequestDtoCopyWithImpl<_AttandanceRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttandanceRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttandanceRequestDto&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.month, month) || other.month == month));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,month);

@override
String toString() {
  return 'AttandanceRequestDto(userId: $userId, month: $month)';
}


}

/// @nodoc
abstract mixin class _$AttandanceRequestDtoCopyWith<$Res> implements $AttandanceRequestDtoCopyWith<$Res> {
  factory _$AttandanceRequestDtoCopyWith(_AttandanceRequestDto value, $Res Function(_AttandanceRequestDto) _then) = __$AttandanceRequestDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'userId') int userId,@JsonKey(name: 'month') String month
});




}
/// @nodoc
class __$AttandanceRequestDtoCopyWithImpl<$Res>
    implements _$AttandanceRequestDtoCopyWith<$Res> {
  __$AttandanceRequestDtoCopyWithImpl(this._self, this._then);

  final _AttandanceRequestDto _self;
  final $Res Function(_AttandanceRequestDto) _then;

/// Create a copy of AttandanceRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? month = null,}) {
  return _then(_AttandanceRequestDto(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
