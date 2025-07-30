// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationData {
  int? get id;
  String? get title;
  String? get content;
  DateTime? get timeNotification;

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationDataCopyWith<NotificationData> get copyWith =>
      _$NotificationDataCopyWithImpl<NotificationData>(
          this as NotificationData, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationData &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.timeNotification, timeNotification) ||
                other.timeNotification == timeNotification));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, content, timeNotification);

  @override
  String toString() {
    return 'NotificationData(id: $id, title: $title, content: $content, timeNotification: $timeNotification)';
  }
}

/// @nodoc
abstract mixin class $NotificationDataCopyWith<$Res> {
  factory $NotificationDataCopyWith(
          NotificationData value, $Res Function(NotificationData) _then) =
      _$NotificationDataCopyWithImpl;
  @useResult
  $Res call(
      {int? id, String? title, String? content, DateTime? timeNotification});
}

/// @nodoc
class _$NotificationDataCopyWithImpl<$Res>
    implements $NotificationDataCopyWith<$Res> {
  _$NotificationDataCopyWithImpl(this._self, this._then);

  final NotificationData _self;
  final $Res Function(NotificationData) _then;

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? content = freezed,
    Object? timeNotification = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _self.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      timeNotification: freezed == timeNotification
          ? _self.timeNotification
          : timeNotification // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [NotificationData].
extension NotificationDataPatterns on NotificationData {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(NotificationDataDefault value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case NotificationDataDefault() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(NotificationDataDefault value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case NotificationDataDefault():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(NotificationDataDefault value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case NotificationDataDefault() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(int? id, String? title, String? content,
            DateTime? timeNotification)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case NotificationDataDefault() when $default != null:
        return $default(
            _that.id, _that.title, _that.content, _that.timeNotification);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            int? id, String? title, String? content, DateTime? timeNotification)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case NotificationDataDefault():
        return $default(
            _that.id, _that.title, _that.content, _that.timeNotification);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(int? id, String? title, String? content,
            DateTime? timeNotification)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case NotificationDataDefault() when $default != null:
        return $default(
            _that.id, _that.title, _that.content, _that.timeNotification);
      case _:
        return null;
    }
  }
}

/// @nodoc

class NotificationDataDefault implements NotificationData {
  NotificationDataDefault(
      {this.id = 0, this.title = '', this.content = '', this.timeNotification});

  @override
  @JsonKey()
  final int? id;
  @override
  @JsonKey()
  final String? title;
  @override
  @JsonKey()
  final String? content;
  @override
  final DateTime? timeNotification;

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationDataDefaultCopyWith<NotificationDataDefault> get copyWith =>
      _$NotificationDataDefaultCopyWithImpl<NotificationDataDefault>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationDataDefault &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.timeNotification, timeNotification) ||
                other.timeNotification == timeNotification));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, content, timeNotification);

  @override
  String toString() {
    return 'NotificationData(id: $id, title: $title, content: $content, timeNotification: $timeNotification)';
  }
}

/// @nodoc
abstract mixin class $NotificationDataDefaultCopyWith<$Res>
    implements $NotificationDataCopyWith<$Res> {
  factory $NotificationDataDefaultCopyWith(NotificationDataDefault value,
          $Res Function(NotificationDataDefault) _then) =
      _$NotificationDataDefaultCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int? id, String? title, String? content, DateTime? timeNotification});
}

/// @nodoc
class _$NotificationDataDefaultCopyWithImpl<$Res>
    implements $NotificationDataDefaultCopyWith<$Res> {
  _$NotificationDataDefaultCopyWithImpl(this._self, this._then);

  final NotificationDataDefault _self;
  final $Res Function(NotificationDataDefault) _then;

  /// Create a copy of NotificationData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? content = freezed,
    Object? timeNotification = freezed,
  }) {
    return _then(NotificationDataDefault(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _self.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      timeNotification: freezed == timeNotification
          ? _self.timeNotification
          : timeNotification // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
