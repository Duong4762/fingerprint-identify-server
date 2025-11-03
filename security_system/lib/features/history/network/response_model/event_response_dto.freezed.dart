// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EventResponseDto {

 String get eventType; String get eventTime;
/// Create a copy of EventResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventResponseDtoCopyWith<EventResponseDto> get copyWith => _$EventResponseDtoCopyWithImpl<EventResponseDto>(this as EventResponseDto, _$identity);

  /// Serializes this EventResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventResponseDto&&(identical(other.eventType, eventType) || other.eventType == eventType)&&(identical(other.eventTime, eventTime) || other.eventTime == eventTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventType,eventTime);

@override
String toString() {
  return 'EventResponseDto(eventType: $eventType, eventTime: $eventTime)';
}


}

/// @nodoc
abstract mixin class $EventResponseDtoCopyWith<$Res>  {
  factory $EventResponseDtoCopyWith(EventResponseDto value, $Res Function(EventResponseDto) _then) = _$EventResponseDtoCopyWithImpl;
@useResult
$Res call({
 String eventType, String eventTime
});




}
/// @nodoc
class _$EventResponseDtoCopyWithImpl<$Res>
    implements $EventResponseDtoCopyWith<$Res> {
  _$EventResponseDtoCopyWithImpl(this._self, this._then);

  final EventResponseDto _self;
  final $Res Function(EventResponseDto) _then;

/// Create a copy of EventResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventType = null,Object? eventTime = null,}) {
  return _then(_self.copyWith(
eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String,eventTime: null == eventTime ? _self.eventTime : eventTime // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EventResponseDto].
extension EventResponseDtoPatterns on EventResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _EventResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _EventResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventType,  String eventTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventResponseDto() when $default != null:
return $default(_that.eventType,_that.eventTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventType,  String eventTime)  $default,) {final _that = this;
switch (_that) {
case _EventResponseDto():
return $default(_that.eventType,_that.eventTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventType,  String eventTime)?  $default,) {final _that = this;
switch (_that) {
case _EventResponseDto() when $default != null:
return $default(_that.eventType,_that.eventTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventResponseDto implements EventResponseDto {
  const _EventResponseDto({required this.eventType, required this.eventTime});
  factory _EventResponseDto.fromJson(Map<String, dynamic> json) => _$EventResponseDtoFromJson(json);

@override final  String eventType;
@override final  String eventTime;

/// Create a copy of EventResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventResponseDtoCopyWith<_EventResponseDto> get copyWith => __$EventResponseDtoCopyWithImpl<_EventResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EventResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventResponseDto&&(identical(other.eventType, eventType) || other.eventType == eventType)&&(identical(other.eventTime, eventTime) || other.eventTime == eventTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventType,eventTime);

@override
String toString() {
  return 'EventResponseDto(eventType: $eventType, eventTime: $eventTime)';
}


}

/// @nodoc
abstract mixin class _$EventResponseDtoCopyWith<$Res> implements $EventResponseDtoCopyWith<$Res> {
  factory _$EventResponseDtoCopyWith(_EventResponseDto value, $Res Function(_EventResponseDto) _then) = __$EventResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String eventType, String eventTime
});




}
/// @nodoc
class __$EventResponseDtoCopyWithImpl<$Res>
    implements _$EventResponseDtoCopyWith<$Res> {
  __$EventResponseDtoCopyWithImpl(this._self, this._then);

  final _EventResponseDto _self;
  final $Res Function(_EventResponseDto) _then;

/// Create a copy of EventResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventType = null,Object? eventTime = null,}) {
  return _then(_EventResponseDto(
eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String,eventTime: null == eventTime ? _self.eventTime : eventTime // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
