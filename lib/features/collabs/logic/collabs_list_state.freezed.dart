// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'collabs_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CollabsListState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CollabsListState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CollabsListState()';
  }
}

/// @nodoc
class $CollabsListStateCopyWith<$Res> {
  $CollabsListStateCopyWith(
      CollabsListState _, $Res Function(CollabsListState) __);
}

/// Adds pattern-matching-related methods to [CollabsListState].
extension CollabsListStatePatterns on CollabsListState {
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
    TResult Function(CollabsListInitial value)? initial,
    TResult Function(CollabsListLoading value)? loading,
    TResult Function(CollabsListLoaded value)? loaded,
    TResult Function(CollabsListError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CollabsListInitial() when initial != null:
        return initial(_that);
      case CollabsListLoading() when loading != null:
        return loading(_that);
      case CollabsListLoaded() when loaded != null:
        return loaded(_that);
      case CollabsListError() when error != null:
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
    required TResult Function(CollabsListInitial value) initial,
    required TResult Function(CollabsListLoading value) loading,
    required TResult Function(CollabsListLoaded value) loaded,
    required TResult Function(CollabsListError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case CollabsListInitial():
        return initial(_that);
      case CollabsListLoading():
        return loading(_that);
      case CollabsListLoaded():
        return loaded(_that);
      case CollabsListError():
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
    TResult? Function(CollabsListInitial value)? initial,
    TResult? Function(CollabsListLoading value)? loading,
    TResult? Function(CollabsListLoaded value)? loaded,
    TResult? Function(CollabsListError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case CollabsListInitial() when initial != null:
        return initial(_that);
      case CollabsListLoading() when loading != null:
        return loading(_that);
      case CollabsListLoaded() when loaded != null:
        return loaded(_that);
      case CollabsListError() when error != null:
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
    TResult Function(List<CollabModel> now, List<CollabModel> planned,
            List<CollabModel> recent, List<CollabModel> past)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CollabsListInitial() when initial != null:
        return initial();
      case CollabsListLoading() when loading != null:
        return loading();
      case CollabsListLoaded() when loaded != null:
        return loaded(_that.now, _that.planned, _that.recent, _that.past);
      case CollabsListError() when error != null:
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
    required TResult Function(List<CollabModel> now, List<CollabModel> planned,
            List<CollabModel> recent, List<CollabModel> past)
        loaded,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case CollabsListInitial():
        return initial();
      case CollabsListLoading():
        return loading();
      case CollabsListLoaded():
        return loaded(_that.now, _that.planned, _that.recent, _that.past);
      case CollabsListError():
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
    TResult? Function(List<CollabModel> now, List<CollabModel> planned,
            List<CollabModel> recent, List<CollabModel> past)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case CollabsListInitial() when initial != null:
        return initial();
      case CollabsListLoading() when loading != null:
        return loading();
      case CollabsListLoaded() when loaded != null:
        return loaded(_that.now, _that.planned, _that.recent, _that.past);
      case CollabsListError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class CollabsListInitial implements CollabsListState {
  const CollabsListInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CollabsListInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CollabsListState.initial()';
  }
}

/// @nodoc

class CollabsListLoading implements CollabsListState {
  const CollabsListLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CollabsListLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CollabsListState.loading()';
  }
}

/// @nodoc

class CollabsListLoaded implements CollabsListState {
  const CollabsListLoaded(
      {required final List<CollabModel> now,
      required final List<CollabModel> planned,
      required final List<CollabModel> recent,
      required final List<CollabModel> past})
      : _now = now,
        _planned = planned,
        _recent = recent,
        _past = past;

  final List<CollabModel> _now;
  List<CollabModel> get now {
    if (_now is EqualUnmodifiableListView) return _now;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_now);
  }

  final List<CollabModel> _planned;
  List<CollabModel> get planned {
    if (_planned is EqualUnmodifiableListView) return _planned;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_planned);
  }

  final List<CollabModel> _recent;
  List<CollabModel> get recent {
    if (_recent is EqualUnmodifiableListView) return _recent;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recent);
  }

  final List<CollabModel> _past;
  List<CollabModel> get past {
    if (_past is EqualUnmodifiableListView) return _past;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_past);
  }

  /// Create a copy of CollabsListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CollabsListLoadedCopyWith<CollabsListLoaded> get copyWith =>
      _$CollabsListLoadedCopyWithImpl<CollabsListLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CollabsListLoaded &&
            const DeepCollectionEquality().equals(other._now, _now) &&
            const DeepCollectionEquality().equals(other._planned, _planned) &&
            const DeepCollectionEquality().equals(other._recent, _recent) &&
            const DeepCollectionEquality().equals(other._past, _past));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_now),
      const DeepCollectionEquality().hash(_planned),
      const DeepCollectionEquality().hash(_recent),
      const DeepCollectionEquality().hash(_past));

  @override
  String toString() {
    return 'CollabsListState.loaded(now: $now, planned: $planned, recent: $recent, past: $past)';
  }
}

/// @nodoc
abstract mixin class $CollabsListLoadedCopyWith<$Res>
    implements $CollabsListStateCopyWith<$Res> {
  factory $CollabsListLoadedCopyWith(
          CollabsListLoaded value, $Res Function(CollabsListLoaded) _then) =
      _$CollabsListLoadedCopyWithImpl;
  @useResult
  $Res call(
      {List<CollabModel> now,
      List<CollabModel> planned,
      List<CollabModel> recent,
      List<CollabModel> past});
}

/// @nodoc
class _$CollabsListLoadedCopyWithImpl<$Res>
    implements $CollabsListLoadedCopyWith<$Res> {
  _$CollabsListLoadedCopyWithImpl(this._self, this._then);

  final CollabsListLoaded _self;
  final $Res Function(CollabsListLoaded) _then;

  /// Create a copy of CollabsListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? now = null,
    Object? planned = null,
    Object? recent = null,
    Object? past = null,
  }) {
    return _then(CollabsListLoaded(
      now: null == now
          ? _self._now
          : now // ignore: cast_nullable_to_non_nullable
              as List<CollabModel>,
      planned: null == planned
          ? _self._planned
          : planned // ignore: cast_nullable_to_non_nullable
              as List<CollabModel>,
      recent: null == recent
          ? _self._recent
          : recent // ignore: cast_nullable_to_non_nullable
              as List<CollabModel>,
      past: null == past
          ? _self._past
          : past // ignore: cast_nullable_to_non_nullable
              as List<CollabModel>,
    ));
  }
}

/// @nodoc

class CollabsListError implements CollabsListState {
  const CollabsListError(this.message);

  final String message;

  /// Create a copy of CollabsListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CollabsListErrorCopyWith<CollabsListError> get copyWith =>
      _$CollabsListErrorCopyWithImpl<CollabsListError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CollabsListError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'CollabsListState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class $CollabsListErrorCopyWith<$Res>
    implements $CollabsListStateCopyWith<$Res> {
  factory $CollabsListErrorCopyWith(
          CollabsListError value, $Res Function(CollabsListError) _then) =
      _$CollabsListErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$CollabsListErrorCopyWithImpl<$Res>
    implements $CollabsListErrorCopyWith<$Res> {
  _$CollabsListErrorCopyWithImpl(this._self, this._then);

  final CollabsListError _self;
  final $Res Function(CollabsListError) _then;

  /// Create a copy of CollabsListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(CollabsListError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
