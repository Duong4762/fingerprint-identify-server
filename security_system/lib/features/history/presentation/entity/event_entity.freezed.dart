// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EventEntity {

 String get eventType; String get eventTime;
/// Create a copy of EventEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventEntityCopyWith<EventEntity> get copyWith => _$EventEntityCopyWithImpl<EventEntity>(this as EventEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventEntity&&(identical(other.eventType, eventType) || other.eventType == eventType)&&(identical(other.eventTime, eventTime) || other.eventTime == eventTime));
}


@override
int get hashCode => Object.hash(runtimeType,eventType,eventTime);

@override
String toString() {
  return 'EventEntity(eventType: $eventType, eventTime: $eventTime)';
}


}

/// @nodoc
abstract mixin class $EventEntityCopyWith<$Res>  {
  factory $EventEntityCopyWith(EventEntity value, $Res Function(EventEntity) _then) = _$EventEntityCopyWithImpl;
@useResult
$Res call({
 String eventType, String eventTime
});




}
/// @nodoc
class _$EventEntityCopyWithImpl<$Res>
    implements $EventEntityCopyWith<$Res> {
  _$EventEntityCopyWithImpl(this._self, this._then);

  final EventEntity _self;
  final $Res Function(EventEntity) _then;

/// Create a copy of EventEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventType = null,Object? eventTime = null,}) {
  return _then(_self.copyWith(
eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String,eventTime: null == eventTime ? _self.eventTime : eventTime // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EventEntity].
extension EventEntityPatterns on EventEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveHealthEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveHealthEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveHealthEntity value)  $default,){
final _that = this;
switch (_that) {
case _ActiveHealthEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveHealthEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveHealthEntity() when $default != null:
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
case _ActiveHealthEntity() when $default != null:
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
case _ActiveHealthEntity():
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
case _ActiveHealthEntity() when $default != null:
return $default(_that.eventType,_that.eventTime);case _:
  return null;

}
}

}

/// @nodoc


class _ActiveHealthEntity implements EventEntity {
  const _ActiveHealthEntity({required this.eventType, required this.eventTime});
  

@override final  String eventType;
@override final  String eventTime;

/// Create a copy of EventEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveHealthEntityCopyWith<_ActiveHealthEntity> get copyWith => __$ActiveHealthEntityCopyWithImpl<_ActiveHealthEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveHealthEntity&&(identical(other.eventType, eventType) || other.eventType == eventType)&&(identical(other.eventTime, eventTime) || other.eventTime == eventTime));
}


@override
int get hashCode => Object.hash(runtimeType,eventType,eventTime);

@override
String toString() {
  return 'EventEntity(eventType: $eventType, eventTime: $eventTime)';
}


}

/// @nodoc
abstract mixin class _$ActiveHealthEntityCopyWith<$Res> implements $EventEntityCopyWith<$Res> {
  factory _$ActiveHealthEntityCopyWith(_ActiveHealthEntity value, $Res Function(_ActiveHealthEntity) _then) = __$ActiveHealthEntityCopyWithImpl;
@override @useResult
$Res call({
 String eventType, String eventTime
});




}
/// @nodoc
class __$ActiveHealthEntityCopyWithImpl<$Res>
    implements _$ActiveHealthEntityCopyWith<$Res> {
  __$ActiveHealthEntityCopyWithImpl(this._self, this._then);

  final _ActiveHealthEntity _self;
  final $Res Function(_ActiveHealthEntity) _then;

/// Create a copy of EventEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventType = null,Object? eventTime = null,}) {
  return _then(_ActiveHealthEntity(
eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String,eventTime: null == eventTime ? _self.eventTime : eventTime // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
