// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attandance_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttandanceResponseDto {

@JsonKey(name: 'workByDay', defaultValue: <WorkByDay>[]) List<WorkByDay> get workByDay;@JsonKey(name: 'totalHoursByMonth', fromJson: _toDouble) double get totalHoursByMonth;
/// Create a copy of AttandanceResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttandanceResponseDtoCopyWith<AttandanceResponseDto> get copyWith => _$AttandanceResponseDtoCopyWithImpl<AttandanceResponseDto>(this as AttandanceResponseDto, _$identity);

  /// Serializes this AttandanceResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttandanceResponseDto&&const DeepCollectionEquality().equals(other.workByDay, workByDay)&&(identical(other.totalHoursByMonth, totalHoursByMonth) || other.totalHoursByMonth == totalHoursByMonth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(workByDay),totalHoursByMonth);

@override
String toString() {
  return 'AttandanceResponseDto(workByDay: $workByDay, totalHoursByMonth: $totalHoursByMonth)';
}


}

/// @nodoc
abstract mixin class $AttandanceResponseDtoCopyWith<$Res>  {
  factory $AttandanceResponseDtoCopyWith(AttandanceResponseDto value, $Res Function(AttandanceResponseDto) _then) = _$AttandanceResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'workByDay', defaultValue: <WorkByDay>[]) List<WorkByDay> workByDay,@JsonKey(name: 'totalHoursByMonth', fromJson: _toDouble) double totalHoursByMonth
});




}
/// @nodoc
class _$AttandanceResponseDtoCopyWithImpl<$Res>
    implements $AttandanceResponseDtoCopyWith<$Res> {
  _$AttandanceResponseDtoCopyWithImpl(this._self, this._then);

  final AttandanceResponseDto _self;
  final $Res Function(AttandanceResponseDto) _then;

/// Create a copy of AttandanceResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workByDay = null,Object? totalHoursByMonth = null,}) {
  return _then(_self.copyWith(
workByDay: null == workByDay ? _self.workByDay : workByDay // ignore: cast_nullable_to_non_nullable
as List<WorkByDay>,totalHoursByMonth: null == totalHoursByMonth ? _self.totalHoursByMonth : totalHoursByMonth // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AttandanceResponseDto].
extension AttandanceResponseDtoPatterns on AttandanceResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttandanceResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttandanceResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttandanceResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AttandanceResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttandanceResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AttandanceResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'workByDay', defaultValue: <WorkByDay>[])  List<WorkByDay> workByDay, @JsonKey(name: 'totalHoursByMonth', fromJson: _toDouble)  double totalHoursByMonth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttandanceResponseDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'workByDay', defaultValue: <WorkByDay>[])  List<WorkByDay> workByDay, @JsonKey(name: 'totalHoursByMonth', fromJson: _toDouble)  double totalHoursByMonth)  $default,) {final _that = this;
switch (_that) {
case _AttandanceResponseDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'workByDay', defaultValue: <WorkByDay>[])  List<WorkByDay> workByDay, @JsonKey(name: 'totalHoursByMonth', fromJson: _toDouble)  double totalHoursByMonth)?  $default,) {final _that = this;
switch (_that) {
case _AttandanceResponseDto() when $default != null:
return $default(_that.workByDay,_that.totalHoursByMonth);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttandanceResponseDto implements AttandanceResponseDto {
  const _AttandanceResponseDto({@JsonKey(name: 'workByDay', defaultValue: <WorkByDay>[]) required final  List<WorkByDay> workByDay, @JsonKey(name: 'totalHoursByMonth', fromJson: _toDouble) required this.totalHoursByMonth}): _workByDay = workByDay;
  factory _AttandanceResponseDto.fromJson(Map<String, dynamic> json) => _$AttandanceResponseDtoFromJson(json);

 final  List<WorkByDay> _workByDay;
@override@JsonKey(name: 'workByDay', defaultValue: <WorkByDay>[]) List<WorkByDay> get workByDay {
  if (_workByDay is EqualUnmodifiableListView) return _workByDay;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workByDay);
}

@override@JsonKey(name: 'totalHoursByMonth', fromJson: _toDouble) final  double totalHoursByMonth;

/// Create a copy of AttandanceResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttandanceResponseDtoCopyWith<_AttandanceResponseDto> get copyWith => __$AttandanceResponseDtoCopyWithImpl<_AttandanceResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttandanceResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttandanceResponseDto&&const DeepCollectionEquality().equals(other._workByDay, _workByDay)&&(identical(other.totalHoursByMonth, totalHoursByMonth) || other.totalHoursByMonth == totalHoursByMonth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_workByDay),totalHoursByMonth);

@override
String toString() {
  return 'AttandanceResponseDto(workByDay: $workByDay, totalHoursByMonth: $totalHoursByMonth)';
}


}

/// @nodoc
abstract mixin class _$AttandanceResponseDtoCopyWith<$Res> implements $AttandanceResponseDtoCopyWith<$Res> {
  factory _$AttandanceResponseDtoCopyWith(_AttandanceResponseDto value, $Res Function(_AttandanceResponseDto) _then) = __$AttandanceResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'workByDay', defaultValue: <WorkByDay>[]) List<WorkByDay> workByDay,@JsonKey(name: 'totalHoursByMonth', fromJson: _toDouble) double totalHoursByMonth
});




}
/// @nodoc
class __$AttandanceResponseDtoCopyWithImpl<$Res>
    implements _$AttandanceResponseDtoCopyWith<$Res> {
  __$AttandanceResponseDtoCopyWithImpl(this._self, this._then);

  final _AttandanceResponseDto _self;
  final $Res Function(_AttandanceResponseDto) _then;

/// Create a copy of AttandanceResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workByDay = null,Object? totalHoursByMonth = null,}) {
  return _then(_AttandanceResponseDto(
workByDay: null == workByDay ? _self._workByDay : workByDay // ignore: cast_nullable_to_non_nullable
as List<WorkByDay>,totalHoursByMonth: null == totalHoursByMonth ? _self.totalHoursByMonth : totalHoursByMonth // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$WorkByDay {

@JsonKey(name: 'day') String get day;@JsonKey(name: 'totalWorkHours', fromJson: _toDouble) double get totalWorkHours;
/// Create a copy of WorkByDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkByDayCopyWith<WorkByDay> get copyWith => _$WorkByDayCopyWithImpl<WorkByDay>(this as WorkByDay, _$identity);

  /// Serializes this WorkByDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkByDay&&(identical(other.day, day) || other.day == day)&&(identical(other.totalWorkHours, totalWorkHours) || other.totalWorkHours == totalWorkHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,day,totalWorkHours);

@override
String toString() {
  return 'WorkByDay(day: $day, totalWorkHours: $totalWorkHours)';
}


}

/// @nodoc
abstract mixin class $WorkByDayCopyWith<$Res>  {
  factory $WorkByDayCopyWith(WorkByDay value, $Res Function(WorkByDay) _then) = _$WorkByDayCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'day') String day,@JsonKey(name: 'totalWorkHours', fromJson: _toDouble) double totalWorkHours
});




}
/// @nodoc
class _$WorkByDayCopyWithImpl<$Res>
    implements $WorkByDayCopyWith<$Res> {
  _$WorkByDayCopyWithImpl(this._self, this._then);

  final WorkByDay _self;
  final $Res Function(WorkByDay) _then;

/// Create a copy of WorkByDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? totalWorkHours = null,}) {
  return _then(_self.copyWith(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,totalWorkHours: null == totalWorkHours ? _self.totalWorkHours : totalWorkHours // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkByDay].
extension WorkByDayPatterns on WorkByDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkByDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkByDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkByDay value)  $default,){
final _that = this;
switch (_that) {
case _WorkByDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkByDay value)?  $default,){
final _that = this;
switch (_that) {
case _WorkByDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'day')  String day, @JsonKey(name: 'totalWorkHours', fromJson: _toDouble)  double totalWorkHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkByDay() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'day')  String day, @JsonKey(name: 'totalWorkHours', fromJson: _toDouble)  double totalWorkHours)  $default,) {final _that = this;
switch (_that) {
case _WorkByDay():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'day')  String day, @JsonKey(name: 'totalWorkHours', fromJson: _toDouble)  double totalWorkHours)?  $default,) {final _that = this;
switch (_that) {
case _WorkByDay() when $default != null:
return $default(_that.day,_that.totalWorkHours);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkByDay implements WorkByDay {
  const _WorkByDay({@JsonKey(name: 'day') required this.day, @JsonKey(name: 'totalWorkHours', fromJson: _toDouble) required this.totalWorkHours});
  factory _WorkByDay.fromJson(Map<String, dynamic> json) => _$WorkByDayFromJson(json);

@override@JsonKey(name: 'day') final  String day;
@override@JsonKey(name: 'totalWorkHours', fromJson: _toDouble) final  double totalWorkHours;

/// Create a copy of WorkByDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkByDayCopyWith<_WorkByDay> get copyWith => __$WorkByDayCopyWithImpl<_WorkByDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkByDayToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkByDay&&(identical(other.day, day) || other.day == day)&&(identical(other.totalWorkHours, totalWorkHours) || other.totalWorkHours == totalWorkHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,day,totalWorkHours);

@override
String toString() {
  return 'WorkByDay(day: $day, totalWorkHours: $totalWorkHours)';
}


}

/// @nodoc
abstract mixin class _$WorkByDayCopyWith<$Res> implements $WorkByDayCopyWith<$Res> {
  factory _$WorkByDayCopyWith(_WorkByDay value, $Res Function(_WorkByDay) _then) = __$WorkByDayCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'day') String day,@JsonKey(name: 'totalWorkHours', fromJson: _toDouble) double totalWorkHours
});




}
/// @nodoc
class __$WorkByDayCopyWithImpl<$Res>
    implements _$WorkByDayCopyWith<$Res> {
  __$WorkByDayCopyWithImpl(this._self, this._then);

  final _WorkByDay _self;
  final $Res Function(_WorkByDay) _then;

/// Create a copy of WorkByDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? totalWorkHours = null,}) {
  return _then(_WorkByDay(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,totalWorkHours: null == totalWorkHours ? _self.totalWorkHours : totalWorkHours // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
