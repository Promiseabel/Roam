// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'venue_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VenueState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is VenueState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'VenueState()';
  }
}

/// @nodoc
class $VenueStateCopyWith<$Res> {
  $VenueStateCopyWith(VenueState _, $Res Function(VenueState) __);
}

/// Adds pattern-matching-related methods to [VenueState].
extension VenueStatePatterns on VenueState {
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
    TResult Function(VenueInitial value)? initial,
    TResult Function(VenueLoading value)? loading,
    TResult Function(VenueLoaded value)? loaded,
    TResult Function(VenueError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case VenueInitial() when initial != null:
        return initial(_that);
      case VenueLoading() when loading != null:
        return loading(_that);
      case VenueLoaded() when loaded != null:
        return loaded(_that);
      case VenueError() when error != null:
        return error(_that);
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
    required TResult Function(VenueInitial value) initial,
    required TResult Function(VenueLoading value) loading,
    required TResult Function(VenueLoaded value) loaded,
    required TResult Function(VenueError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case VenueInitial():
        return initial(_that);
      case VenueLoading():
        return loading(_that);
      case VenueLoaded():
        return loaded(_that);
      case VenueError():
        return error(_that);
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
    TResult? Function(VenueInitial value)? initial,
    TResult? Function(VenueLoading value)? loading,
    TResult? Function(VenueLoaded value)? loaded,
    TResult? Function(VenueError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case VenueInitial() when initial != null:
        return initial(_that);
      case VenueLoading() when loading != null:
        return loading(_that);
      case VenueLoaded() when loaded != null:
        return loaded(_that);
      case VenueError() when error != null:
        return error(_that);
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
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(VenueModel venue, List<CheckInModel> activeCheckIns,
            List<dynamic> activeEvents)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case VenueInitial() when initial != null:
        return initial();
      case VenueLoading() when loading != null:
        return loading();
      case VenueLoaded() when loaded != null:
        return loaded(_that.venue, _that.activeCheckIns, _that.activeEvents);
      case VenueError() when error != null:
        return error(_that.message);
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
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(VenueModel venue,
            List<CheckInModel> activeCheckIns, List<dynamic> activeEvents)
        loaded,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case VenueInitial():
        return initial();
      case VenueLoading():
        return loading();
      case VenueLoaded():
        return loaded(_that.venue, _that.activeCheckIns, _that.activeEvents);
      case VenueError():
        return error(_that.message);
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
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(VenueModel venue, List<CheckInModel> activeCheckIns,
            List<dynamic> activeEvents)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case VenueInitial() when initial != null:
        return initial();
      case VenueLoading() when loading != null:
        return loading();
      case VenueLoaded() when loaded != null:
        return loaded(_that.venue, _that.activeCheckIns, _that.activeEvents);
      case VenueError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class VenueInitial implements VenueState {
  const VenueInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is VenueInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'VenueState.initial()';
  }
}

/// @nodoc

class VenueLoading implements VenueState {
  const VenueLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is VenueLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'VenueState.loading()';
  }
}

/// @nodoc

class VenueLoaded implements VenueState {
  const VenueLoaded(
      {required this.venue,
      required final List<CheckInModel> activeCheckIns,
      final List<dynamic> activeEvents = const []})
      : _activeCheckIns = activeCheckIns,
        _activeEvents = activeEvents;

  final VenueModel venue;
  final List<CheckInModel> _activeCheckIns;
  List<CheckInModel> get activeCheckIns {
    if (_activeCheckIns is EqualUnmodifiableListView) return _activeCheckIns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activeCheckIns);
  }

  final List<dynamic> _activeEvents;
  @JsonKey()
  List<dynamic> get activeEvents {
    if (_activeEvents is EqualUnmodifiableListView) return _activeEvents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activeEvents);
  }

  /// Create a copy of VenueState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VenueLoadedCopyWith<VenueLoaded> get copyWith =>
      _$VenueLoadedCopyWithImpl<VenueLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VenueLoaded &&
            (identical(other.venue, venue) || other.venue == venue) &&
            const DeepCollectionEquality()
                .equals(other._activeCheckIns, _activeCheckIns) &&
            const DeepCollectionEquality()
                .equals(other._activeEvents, _activeEvents));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      venue,
      const DeepCollectionEquality().hash(_activeCheckIns),
      const DeepCollectionEquality().hash(_activeEvents));

  @override
  String toString() {
    return 'VenueState.loaded(venue: $venue, activeCheckIns: $activeCheckIns, activeEvents: $activeEvents)';
  }
}

/// @nodoc
abstract mixin class $VenueLoadedCopyWith<$Res>
    implements $VenueStateCopyWith<$Res> {
  factory $VenueLoadedCopyWith(
          VenueLoaded value, $Res Function(VenueLoaded) _then) =
      _$VenueLoadedCopyWithImpl;
  @useResult
  $Res call(
      {VenueModel venue,
      List<CheckInModel> activeCheckIns,
      List<dynamic> activeEvents});

  $VenueModelCopyWith<$Res> get venue;
}

/// @nodoc
class _$VenueLoadedCopyWithImpl<$Res> implements $VenueLoadedCopyWith<$Res> {
  _$VenueLoadedCopyWithImpl(this._self, this._then);

  final VenueLoaded _self;
  final $Res Function(VenueLoaded) _then;

  /// Create a copy of VenueState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? venue = null,
    Object? activeCheckIns = null,
    Object? activeEvents = null,
  }) {
    return _then(VenueLoaded(
      venue: null == venue
          ? _self.venue
          : venue // ignore: cast_nullable_to_non_nullable
              as VenueModel,
      activeCheckIns: null == activeCheckIns
          ? _self._activeCheckIns
          : activeCheckIns // ignore: cast_nullable_to_non_nullable
              as List<CheckInModel>,
      activeEvents: null == activeEvents
          ? _self._activeEvents
          : activeEvents // ignore: cast_nullable_to_non_nullable
              as List<dynamic>,
    ));
  }

  /// Create a copy of VenueState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VenueModelCopyWith<$Res> get venue {
    return $VenueModelCopyWith<$Res>(_self.venue, (value) {
      return _then(_self.copyWith(venue: value));
    });
  }
}

/// @nodoc

class VenueError implements VenueState {
  const VenueError(this.message);

  final String message;

  /// Create a copy of VenueState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VenueErrorCopyWith<VenueError> get copyWith =>
      _$VenueErrorCopyWithImpl<VenueError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VenueError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'VenueState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class $VenueErrorCopyWith<$Res>
    implements $VenueStateCopyWith<$Res> {
  factory $VenueErrorCopyWith(
          VenueError value, $Res Function(VenueError) _then) =
      _$VenueErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$VenueErrorCopyWithImpl<$Res> implements $VenueErrorCopyWith<$Res> {
  _$VenueErrorCopyWithImpl(this._self, this._then);

  final VenueError _self;
  final $Res Function(VenueError) _then;

  /// Create a copy of VenueState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(VenueError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
