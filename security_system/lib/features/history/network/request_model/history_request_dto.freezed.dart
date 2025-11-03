// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'history_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HistoryRequestDto {

@JsonKey(name: 'userId') int get userId;@JsonKey(name: 'date') String get date;
/// Create a copy of HistoryRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryRequestDtoCopyWith<HistoryRequestDto> get copyWith => _$HistoryRequestDtoCopyWithImpl<HistoryRequestDto>(this as HistoryRequestDto, _$identity);

  /// Serializes this HistoryRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryRequestDto&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.date, date) || other.date == date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,date);

@override
String toString() {
  return 'HistoryRequestDto(userId: $userId, date: $date)';
}


}

/// @nodoc
abstract mixin class $HistoryRequestDtoCopyWith<$Res>  {
  factory $HistoryRequestDtoCopyWith(HistoryRequestDto value, $Res Function(HistoryRequestDto) _then) = _$HistoryRequestDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'userId') int userId,@JsonKey(name: 'date') String date
});




}
/// @nodoc
class _$HistoryRequestDtoCopyWithImpl<$Res>
    implements $HistoryRequestDtoCopyWith<$Res> {
  _$HistoryRequestDtoCopyWithImpl(this._self, this._then);

  final HistoryRequestDto _self;
  final $Res Function(HistoryRequestDto) _then;

/// Create a copy of HistoryRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? date = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HistoryRequestDto].
extension HistoryRequestDtoPatterns on HistoryRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistoryRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistoryRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _HistoryRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistoryRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _HistoryRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'userId')  int userId, @JsonKey(name: 'date')  String date)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryRequestDto() when $default != null:
return $default(_that.userId,_that.date);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'userId')  int userId, @JsonKey(name: 'date')  String date)  $default,) {final _that = this;
switch (_that) {
case _HistoryRequestDto():
return $default(_that.userId,_that.date);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'userId')  int userId, @JsonKey(name: 'date')  String date)?  $default,) {final _that = this;
switch (_that) {
case _HistoryRequestDto() when $default != null:
return $default(_that.userId,_that.date);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HistoryRequestDto implements HistoryRequestDto {
  const _HistoryRequestDto({@JsonKey(name: 'userId') required this.userId, @JsonKey(name: 'date') required this.date});
  factory _HistoryRequestDto.fromJson(Map<String, dynamic> json) => _$HistoryRequestDtoFromJson(json);

@override@JsonKey(name: 'userId') final  int userId;
@override@JsonKey(name: 'date') final  String date;

/// Create a copy of HistoryRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryRequestDtoCopyWith<_HistoryRequestDto> get copyWith => __$HistoryRequestDtoCopyWithImpl<_HistoryRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HistoryRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryRequestDto&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.date, date) || other.date == date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,date);

@override
String toString() {
  return 'HistoryRequestDto(userId: $userId, date: $date)';
}


}

/// @nodoc
abstract mixin class _$HistoryRequestDtoCopyWith<$Res> implements $HistoryRequestDtoCopyWith<$Res> {
  factory _$HistoryRequestDtoCopyWith(_HistoryRequestDto value, $Res Function(_HistoryRequestDto) _then) = __$HistoryRequestDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'userId') int userId,@JsonKey(name: 'date') String date
});




}
/// @nodoc
class __$HistoryRequestDtoCopyWithImpl<$Res>
    implements _$HistoryRequestDtoCopyWith<$Res> {
  __$HistoryRequestDtoCopyWithImpl(this._self, this._then);

  final _HistoryRequestDto _self;
  final $Res Function(_HistoryRequestDto) _then;

/// Create a copy of HistoryRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? date = null,}) {
  return _then(_HistoryRequestDto(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
