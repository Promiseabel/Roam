// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_create_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EventCreateParams {
  String get name;
  String get vibe;
  int get durationMinutes;
  double get radius;
  String get visibility;
  String? get venueId;
  String? get venueName;
  String? get description;

  /// Create a copy of EventCreateParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EventCreateParamsCopyWith<EventCreateParams> get copyWith =>
      _$EventCreateParamsCopyWithImpl<EventCreateParams>(
          this as EventCreateParams, _$identity);

  /// Serializes this EventCreateParams to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EventCreateParams &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.vibe, vibe) || other.vibe == vibe) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            (identical(other.radius, radius) || other.radius == radius) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility) &&
            (identical(other.venueId, venueId) || other.venueId == venueId) &&
            (identical(other.venueName, venueName) ||
                other.venueName == venueName) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, vibe, durationMinutes,
      radius, visibility, venueId, venueName, description);

  @override
  String toString() {
    return 'EventCreateParams(name: $name, vibe: $vibe, durationMinutes: $durationMinutes, radius: $radius, visibility: $visibility, venueId: $venueId, venueName: $venueName, description: $description)';
  }
}

/// @nodoc
abstract mixin class $EventCreateParamsCopyWith<$Res> {
  factory $EventCreateParamsCopyWith(
          EventCreateParams value, $Res Function(EventCreateParams) _then) =
      _$EventCreateParamsCopyWithImpl;
  @useResult
  $Res call(
      {String name,
      String vibe,
      int durationMinutes,
      double radius,
      String visibility,
      String? venueId,
      String? venueName,
      String? description});
}

/// @nodoc
class _$EventCreateParamsCopyWithImpl<$Res>
    implements $EventCreateParamsCopyWith<$Res> {
  _$EventCreateParamsCopyWithImpl(this._self, this._then);

  final EventCreateParams _self;
  final $Res Function(EventCreateParams) _then;

  /// Create a copy of EventCreateParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? vibe = null,
    Object? durationMinutes = null,
    Object? radius = null,
    Object? visibility = null,
    Object? venueId = freezed,
    Object? venueName = freezed,
    Object? description = freezed,
  }) {
    return _then(_self.copyWith(
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      vibe: null == vibe
          ? _self.vibe
          : vibe // ignore: cast_nullable_to_non_nullable
              as String,
      durationMinutes: null == durationMinutes
          ? _self.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      radius: null == radius
          ? _self.radius
          : radius // ignore: cast_nullable_to_non_nullable
              as double,
      visibility: null == visibility
          ? _self.visibility
          : visibility // ignore: cast_nullable_to_non_nullable
              as String,
      venueId: freezed == venueId
          ? _self.venueId
          : venueId // ignore: cast_nullable_to_non_nullable
              as String?,
      venueName: freezed == venueName
          ? _self.venueName
          : venueName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [EventCreateParams].
extension EventCreateParamsPatterns on EventCreateParams {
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
    TResult Function(_EventCreateParams value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EventCreateParams() when $default != null:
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
    TResult Function(_EventCreateParams value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventCreateParams():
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
    TResult? Function(_EventCreateParams value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventCreateParams() when $default != null:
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
    TResult Function(
            String name,
            String vibe,
            int durationMinutes,
            double radius,
            String visibility,
            String? venueId,
            String? venueName,
            String? description)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EventCreateParams() when $default != null:
        return $default(
            _that.name,
            _that.vibe,
            _that.durationMinutes,
            _that.radius,
            _that.visibility,
            _that.venueId,
            _that.venueName,
            _that.description);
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
            String name,
            String vibe,
            int durationMinutes,
            double radius,
            String visibility,
            String? venueId,
            String? venueName,
            String? description)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventCreateParams():
        return $default(
            _that.name,
            _that.vibe,
            _that.durationMinutes,
            _that.radius,
            _that.visibility,
            _that.venueId,
            _that.venueName,
            _that.description);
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
    TResult? Function(
            String name,
            String vibe,
            int durationMinutes,
            double radius,
            String visibility,
            String? venueId,
            String? venueName,
            String? description)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventCreateParams() when $default != null:
        return $default(
            _that.name,
            _that.vibe,
            _that.durationMinutes,
            _that.radius,
            _that.visibility,
            _that.venueId,
            _that.venueName,
            _that.description);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _EventCreateParams implements EventCreateParams {
  const _EventCreateParams(
      {required this.name,
      required this.vibe,
      required this.durationMinutes,
      required this.radius,
      required this.visibility,
      this.venueId,
      this.venueName,
      this.description});
  factory _EventCreateParams.fromJson(Map<String, dynamic> json) =>
      _$EventCreateParamsFromJson(json);

  @override
  final String name;
  @override
  final String vibe;
  @override
  final int durationMinutes;
  @override
  final double radius;
  @override
  final String visibility;
  @override
  final String? venueId;
  @override
  final String? venueName;
  @override
  final String? description;

  /// Create a copy of EventCreateParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EventCreateParamsCopyWith<_EventCreateParams> get copyWith =>
      __$EventCreateParamsCopyWithImpl<_EventCreateParams>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$EventCreateParamsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EventCreateParams &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.vibe, vibe) || other.vibe == vibe) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            (identical(other.radius, radius) || other.radius == radius) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility) &&
            (identical(other.venueId, venueId) || other.venueId == venueId) &&
            (identical(other.venueName, venueName) ||
                other.venueName == venueName) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, vibe, durationMinutes,
      radius, visibility, venueId, venueName, description);

  @override
  String toString() {
    return 'EventCreateParams(name: $name, vibe: $vibe, durationMinutes: $durationMinutes, radius: $radius, visibility: $visibility, venueId: $venueId, venueName: $venueName, description: $description)';
  }
}

/// @nodoc
abstract mixin class _$EventCreateParamsCopyWith<$Res>
    implements $EventCreateParamsCopyWith<$Res> {
  factory _$EventCreateParamsCopyWith(
          _EventCreateParams value, $Res Function(_EventCreateParams) _then) =
      __$EventCreateParamsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String name,
      String vibe,
      int durationMinutes,
      double radius,
      String visibility,
      String? venueId,
      String? venueName,
      String? description});
}

/// @nodoc
class __$EventCreateParamsCopyWithImpl<$Res>
    implements _$EventCreateParamsCopyWith<$Res> {
  __$EventCreateParamsCopyWithImpl(this._self, this._then);

  final _EventCreateParams _self;
  final $Res Function(_EventCreateParams) _then;

  /// Create a copy of EventCreateParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = null,
    Object? vibe = null,
    Object? durationMinutes = null,
    Object? radius = null,
    Object? visibility = null,
    Object? venueId = freezed,
    Object? venueName = freezed,
    Object? description = freezed,
  }) {
    return _then(_EventCreateParams(
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      vibe: null == vibe
          ? _self.vibe
          : vibe // ignore: cast_nullable_to_non_nullable
              as String,
      durationMinutes: null == durationMinutes
          ? _self.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      radius: null == radius
          ? _self.radius
          : radius // ignore: cast_nullable_to_non_nullable
              as double,
      visibility: null == visibility
          ? _self.visibility
          : visibility // ignore: cast_nullable_to_non_nullable
              as String,
      venueId: freezed == venueId
          ? _self.venueId
          : venueId // ignore: cast_nullable_to_non_nullable
              as String?,
      venueName: freezed == venueName
          ? _self.venueName
          : venueName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
