// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attandance_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AttandanceEntity {

 List<WorkByDayEntity> get workByDay; double get totalHoursByMonth;
/// Create a copy of AttandanceEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttandanceEntityCopyWith<AttandanceEntity> get copyWith => _$AttandanceEntityCopyWithImpl<AttandanceEntity>(this as AttandanceEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttandanceEntity&&const DeepCollectionEquality().equals(other.workByDay, workByDay)&&(identical(other.totalHoursByMonth, totalHoursByMonth) || other.totalHoursByMonth == totalHoursByMonth));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(workByDay),totalHoursByMonth);

@override
String toString() {
  return 'AttandanceEntity(workByDay: $workByDay, totalHoursByMonth: $totalHoursByMonth)';
}


}

/// @nodoc
abstract mixin class $AttandanceEntityCopyWith<$Res>  {
  factory $AttandanceEntityCopyWith(AttandanceEntity value, $Res Function(AttandanceEntity) _then) = _$AttandanceEntityCopyWithImpl;
@useResult
$Res call({
 List<WorkByDayEntity> workByDay, double totalHoursByMonth
});




}
/// @nodoc
class _$AttandanceEntityCopyWithImpl<$Res>
    implements $AttandanceEntityCopyWith<$Res> {
  _$AttandanceEntityCopyWithImpl(this._self, this._then);

  final AttandanceEntity _self;
  final $Res Function(AttandanceEntity) _then;

/// Create a copy of AttandanceEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workByDay = null,Object? totalHoursByMonth = null,}) {
  return _then(_self.copyWith(
workByDay: null == workByDay ? _self.workByDay : workByDay // ignore: cast_nullable_to_non_nullable
as List<WorkByDayEntity>,totalHoursByMonth: null == totalHoursByMonth ? _self.totalHoursByMonth : totalHoursByMonth // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AttandanceEntity].
extension AttandanceEntityPatterns on AttandanceEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttandanceEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttandanceEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttandanceEntity value)  $default,){
final _that = this;
switch (_that) {
case _AttandanceEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttandanceEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AttandanceEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WorkByDayEntity> workByDay,  double totalHoursByMonth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttandanceEntity() when $default != null:
return $default(_that.workByDay,_that.totalHoursByMonth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WorkByDayEntity> workByDay,  double totalHoursByMonth)  $default,) {final _that = this;
switch (_that) {
case _AttandanceEntity():
return $default(_that.workByDay,_that.totalHoursByMonth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WorkByDayEntity> workByDay,  double totalHoursByMonth)?  $default,) {final _that = this;
switch (_that) {
case _AttandanceEntity() when $default != null:
return $default(_that.workByDay,_that.totalHoursByMonth);case _:
  return null;

}
}

}

/// @nodoc


class _AttandanceEntity implements AttandanceEntity {
  const _AttandanceEntity({required final  List<WorkByDayEntity> workByDay, required this.totalHoursByMonth}): _workByDay = workByDay;
  

 final  List<WorkByDayEntity> _workByDay;
@override List<WorkByDayEntity> get workByDay {
  if (_workByDay is EqualUnmodifiableListView) return _workByDay;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workByDay);
}

@override final  double totalHoursByMonth;

/// Create a copy of AttandanceEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttandanceEntityCopyWith<_AttandanceEntity> get copyWith => __$AttandanceEntityCopyWithImpl<_AttandanceEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttandanceEntity&&const DeepCollectionEquality().equals(other._workByDay, _workByDay)&&(identical(other.totalHoursByMonth, totalHoursByMonth) || other.totalHoursByMonth == totalHoursByMonth));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_workByDay),totalHoursByMonth);

@override
String toString() {
  return 'AttandanceEntity(workByDay: $workByDay, totalHoursByMonth: $totalHoursByMonth)';
}


}

/// @nodoc
abstract mixin class _$AttandanceEntityCopyWith<$Res> implements $AttandanceEntityCopyWith<$Res> {
  factory _$AttandanceEntityCopyWith(_AttandanceEntity value, $Res Function(_AttandanceEntity) _then) = __$AttandanceEntityCopyWithImpl;
@override @useResult
$Res call({
 List<WorkByDayEntity> workByDay, double totalHoursByMonth
});




}
/// @nodoc
class __$AttandanceEntityCopyWithImpl<$Res>
    implements _$AttandanceEntityCopyWith<$Res> {
  __$AttandanceEntityCopyWithImpl(this._self, this._then);

  final _AttandanceEntity _self;
  final $Res Function(_AttandanceEntity) _then;

/// Create a copy of AttandanceEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workByDay = null,Object? totalHoursByMonth = null,}) {
  return _then(_AttandanceEntity(
workByDay: null == workByDay ? _self._workByDay : workByDay // ignore: cast_nullable_to_non_nullable
as List<WorkByDayEntity>,totalHoursByMonth: null == totalHoursByMonth ? _self.totalHoursByMonth : totalHoursByMonth // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$WorkByDayEntity {

 String get day; double get totalWorkHours;
/// Create a copy of WorkByDayEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkByDayEntityCopyWith<WorkByDayEntity> get copyWith => _$WorkByDayEntityCopyWithImpl<WorkByDayEntity>(this as WorkByDayEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkByDayEntity&&(identical(other.day, day) || other.day == day)&&(identical(other.totalWorkHours, totalWorkHours) || other.totalWorkHours == totalWorkHours));
}


@override
int get hashCode => Object.hash(runtimeType,day,totalWorkHours);

@override
String toString() {
  return 'WorkByDayEntity(day: $day, totalWorkHours: $totalWorkHours)';
}


}

/// @nodoc
abstract mixin class $WorkByDayEntityCopyWith<$Res>  {
  factory $WorkByDayEntityCopyWith(WorkByDayEntity value, $Res Function(WorkByDayEntity) _then) = _$WorkByDayEntityCopyWithImpl;
@useResult
$Res call({
 String day, double totalWorkHours
});




}
/// @nodoc
class _$WorkByDayEntityCopyWithImpl<$Res>
    implements $WorkByDayEntityCopyWith<$Res> {
  _$WorkByDayEntityCopyWithImpl(this._self, this._then);

  final WorkByDayEntity _self;
  final $Res Function(WorkByDayEntity) _then;

/// Create a copy of WorkByDayEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? totalWorkHours = null,}) {
  return _then(_self.copyWith(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,totalWorkHours: null == totalWorkHours ? _self.totalWorkHours : totalWorkHours // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkByDayEntity].
extension WorkByDayEntityPatterns on WorkByDayEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkByDayEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkByDayEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkByDayEntity value)  $default,){
final _that = this;
switch (_that) {
case _WorkByDayEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkByDayEntity value)?  $default,){
final _that = this;
switch (_that) {
case _WorkByDayEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String day,  double totalWorkHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkByDayEntity() when $default != null:
return $default(_that.day,_that.totalWorkHours);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String day,  double totalWorkHours)  $default,) {final _that = this;
switch (_that) {
case _WorkByDayEntity():
return $default(_that.day,_that.totalWorkHours);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String day,  double totalWorkHours)?  $default,) {final _that = this;
switch (_that) {
case _WorkByDayEntity() when $default != null:
return $default(_that.day,_that.totalWorkHours);case _:
  return null;

}
}

}

/// @nodoc


class _WorkByDayEntity implements WorkByDayEntity {
  const _WorkByDayEntity({required this.day, required this.totalWorkHours});
  

@override final  String day;
@override final  double totalWorkHours;

/// Create a copy of WorkByDayEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkByDayEntityCopyWith<_WorkByDayEntity> get copyWith => __$WorkByDayEntityCopyWithImpl<_WorkByDayEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkByDayEntity&&(identical(other.day, day) || other.day == day)&&(identical(other.totalWorkHours, totalWorkHours) || other.totalWorkHours == totalWorkHours));
}


@override
int get hashCode => Object.hash(runtimeType,day,totalWorkHours);

@override
String toString() {
  return 'WorkByDayEntity(day: $day, totalWorkHours: $totalWorkHours)';
}


}

/// @nodoc
abstract mixin class _$WorkByDayEntityCopyWith<$Res> implements $WorkByDayEntityCopyWith<$Res> {
  factory _$WorkByDayEntityCopyWith(_WorkByDayEntity value, $Res Function(_WorkByDayEntity) _then) = __$WorkByDayEntityCopyWithImpl;
@override @useResult
$Res call({
 String day, double totalWorkHours
});




}
/// @nodoc
class __$WorkByDayEntityCopyWithImpl<$Res>
    implements _$WorkByDayEntityCopyWith<$Res> {
  __$WorkByDayEntityCopyWithImpl(this._self, this._then);

  final _WorkByDayEntity _self;
  final $Res Function(_WorkByDayEntity) _then;

/// Create a copy of WorkByDayEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? totalWorkHours = null,}) {
  return _then(_WorkByDayEntity(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,totalWorkHours: null == totalWorkHours ? _self.totalWorkHours : totalWorkHours // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
