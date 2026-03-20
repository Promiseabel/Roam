// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'venue_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VenueEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is VenueEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'VenueEvent()';
  }
}

/// @nodoc
class $VenueEventCopyWith<$Res> {
  $VenueEventCopyWith(VenueEvent _, $Res Function(VenueEvent) __);
}

/// Adds pattern-matching-related methods to [VenueEvent].
extension VenueEventPatterns on VenueEvent {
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
  TResult maybeMap<TResult extends Object?>({
    TResult Function(VenueStarted value)? started,
    TResult Function(VenueRefreshRequested value)? refreshRequested,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case VenueStarted() when started != null:
        return started(_that);
      case VenueRefreshRequested() when refreshRequested != null:
        return refreshRequested(_that);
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
  TResult map<TResult extends Object?>({
    required TResult Function(VenueStarted value) started,
    required TResult Function(VenueRefreshRequested value) refreshRequested,
  }) {
    final _that = this;
    switch (_that) {
      case VenueStarted():
        return started(_that);
      case VenueRefreshRequested():
        return refreshRequested(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(VenueStarted value)? started,
    TResult? Function(VenueRefreshRequested value)? refreshRequested,
  }) {
    final _that = this;
    switch (_that) {
      case VenueStarted() when started != null:
        return started(_that);
      case VenueRefreshRequested() when refreshRequested != null:
        return refreshRequested(_that);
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
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String venueId)? started,
    TResult Function()? refreshRequested,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case VenueStarted() when started != null:
        return started(_that.venueId);
      case VenueRefreshRequested() when refreshRequested != null:
        return refreshRequested();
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
  TResult when<TResult extends Object?>({
    required TResult Function(String venueId) started,
    required TResult Function() refreshRequested,
  }) {
    final _that = this;
    switch (_that) {
      case VenueStarted():
        return started(_that.venueId);
      case VenueRefreshRequested():
        return refreshRequested();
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String venueId)? started,
    TResult? Function()? refreshRequested,
  }) {
    final _that = this;
    switch (_that) {
      case VenueStarted() when started != null:
        return started(_that.venueId);
      case VenueRefreshRequested() when refreshRequested != null:
        return refreshRequested();
      case _:
        return null;
    }
  }
}

/// @nodoc

class VenueStarted implements VenueEvent {
  const VenueStarted(this.venueId);

  final String venueId;

  /// Create a copy of VenueEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VenueStartedCopyWith<VenueStarted> get copyWith =>
      _$VenueStartedCopyWithImpl<VenueStarted>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VenueStarted &&
            (identical(other.venueId, venueId) || other.venueId == venueId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, venueId);

  @override
  String toString() {
    return 'VenueEvent.started(venueId: $venueId)';
  }
}

/// @nodoc
abstract mixin class $VenueStartedCopyWith<$Res>
    implements $VenueEventCopyWith<$Res> {
  factory $VenueStartedCopyWith(
          VenueStarted value, $Res Function(VenueStarted) _then) =
      _$VenueStartedCopyWithImpl;
  @useResult
  $Res call({String venueId});
}

/// @nodoc
class _$VenueStartedCopyWithImpl<$Res> implements $VenueStartedCopyWith<$Res> {
  _$VenueStartedCopyWithImpl(this._self, this._then);

  final VenueStarted _self;
  final $Res Function(VenueStarted) _then;

  /// Create a copy of VenueEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? venueId = null,
  }) {
    return _then(VenueStarted(
      null == venueId
          ? _self.venueId
          : venueId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class VenueRefreshRequested implements VenueEvent {
  const VenueRefreshRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is VenueRefreshRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'VenueEvent.refreshRequested()';
  }
}

// dart format on
