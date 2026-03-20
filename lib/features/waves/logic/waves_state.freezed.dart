// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'waves_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WavesState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WavesState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'WavesState()';
  }
}

/// @nodoc
class $WavesStateCopyWith<$Res> {
  $WavesStateCopyWith(WavesState _, $Res Function(WavesState) __);
}

/// Adds pattern-matching-related methods to [WavesState].
extension WavesStatePatterns on WavesState {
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
    TResult Function(WavesInitial value)? initial,
    TResult Function(WavesLoading value)? loading,
    TResult Function(WavesLoaded value)? loaded,
    TResult Function(WavesError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case WavesInitial() when initial != null:
        return initial(_that);
      case WavesLoading() when loading != null:
        return loading(_that);
      case WavesLoaded() when loaded != null:
        return loaded(_that);
      case WavesError() when error != null:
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
    required TResult Function(WavesInitial value) initial,
    required TResult Function(WavesLoading value) loading,
    required TResult Function(WavesLoaded value) loaded,
    required TResult Function(WavesError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case WavesInitial():
        return initial(_that);
      case WavesLoading():
        return loading(_that);
      case WavesLoaded():
        return loaded(_that);
      case WavesError():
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
    TResult? Function(WavesInitial value)? initial,
    TResult? Function(WavesLoading value)? loading,
    TResult? Function(WavesLoaded value)? loaded,
    TResult? Function(WavesError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case WavesInitial() when initial != null:
        return initial(_that);
      case WavesLoading() when loading != null:
        return loading(_that);
      case WavesLoaded() when loaded != null:
        return loaded(_that);
      case WavesError() when error != null:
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
    TResult Function(List<WaveModel> received, List<WaveModel> sent,
            List<WaveModel> mutual)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case WavesInitial() when initial != null:
        return initial();
      case WavesLoading() when loading != null:
        return loading();
      case WavesLoaded() when loaded != null:
        return loaded(_that.received, _that.sent, _that.mutual);
      case WavesError() when error != null:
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
    required TResult Function(List<WaveModel> received, List<WaveModel> sent,
            List<WaveModel> mutual)
        loaded,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case WavesInitial():
        return initial();
      case WavesLoading():
        return loading();
      case WavesLoaded():
        return loaded(_that.received, _that.sent, _that.mutual);
      case WavesError():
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
    TResult? Function(List<WaveModel> received, List<WaveModel> sent,
            List<WaveModel> mutual)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case WavesInitial() when initial != null:
        return initial();
      case WavesLoading() when loading != null:
        return loading();
      case WavesLoaded() when loaded != null:
        return loaded(_that.received, _that.sent, _that.mutual);
      case WavesError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class WavesInitial implements WavesState {
  const WavesInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WavesInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'WavesState.initial()';
  }
}

/// @nodoc

class WavesLoading implements WavesState {
  const WavesLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WavesLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'WavesState.loading()';
  }
}

/// @nodoc

class WavesLoaded implements WavesState {
  const WavesLoaded(
      {required final List<WaveModel> received,
      required final List<WaveModel> sent,
      required final List<WaveModel> mutual})
      : _received = received,
        _sent = sent,
        _mutual = mutual;

  final List<WaveModel> _received;
  List<WaveModel> get received {
    if (_received is EqualUnmodifiableListView) return _received;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_received);
  }

  final List<WaveModel> _sent;
  List<WaveModel> get sent {
    if (_sent is EqualUnmodifiableListView) return _sent;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sent);
  }

  final List<WaveModel> _mutual;
  List<WaveModel> get mutual {
    if (_mutual is EqualUnmodifiableListView) return _mutual;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mutual);
  }

  /// Create a copy of WavesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WavesLoadedCopyWith<WavesLoaded> get copyWith =>
      _$WavesLoadedCopyWithImpl<WavesLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WavesLoaded &&
            const DeepCollectionEquality().equals(other._received, _received) &&
            const DeepCollectionEquality().equals(other._sent, _sent) &&
            const DeepCollectionEquality().equals(other._mutual, _mutual));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_received),
      const DeepCollectionEquality().hash(_sent),
      const DeepCollectionEquality().hash(_mutual));

  @override
  String toString() {
    return 'WavesState.loaded(received: $received, sent: $sent, mutual: $mutual)';
  }
}

/// @nodoc
abstract mixin class $WavesLoadedCopyWith<$Res>
    implements $WavesStateCopyWith<$Res> {
  factory $WavesLoadedCopyWith(
          WavesLoaded value, $Res Function(WavesLoaded) _then) =
      _$WavesLoadedCopyWithImpl;
  @useResult
  $Res call(
      {List<WaveModel> received, List<WaveModel> sent, List<WaveModel> mutual});
}

/// @nodoc
class _$WavesLoadedCopyWithImpl<$Res> implements $WavesLoadedCopyWith<$Res> {
  _$WavesLoadedCopyWithImpl(this._self, this._then);

  final WavesLoaded _self;
  final $Res Function(WavesLoaded) _then;

  /// Create a copy of WavesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? received = null,
    Object? sent = null,
    Object? mutual = null,
  }) {
    return _then(WavesLoaded(
      received: null == received
          ? _self._received
          : received // ignore: cast_nullable_to_non_nullable
              as List<WaveModel>,
      sent: null == sent
          ? _self._sent
          : sent // ignore: cast_nullable_to_non_nullable
              as List<WaveModel>,
      mutual: null == mutual
          ? _self._mutual
          : mutual // ignore: cast_nullable_to_non_nullable
              as List<WaveModel>,
    ));
  }
}

/// @nodoc

class WavesError implements WavesState {
  const WavesError(this.message);

  final String message;

  /// Create a copy of WavesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WavesErrorCopyWith<WavesError> get copyWith =>
      _$WavesErrorCopyWithImpl<WavesError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WavesError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'WavesState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class $WavesErrorCopyWith<$Res>
    implements $WavesStateCopyWith<$Res> {
  factory $WavesErrorCopyWith(
          WavesError value, $Res Function(WavesError) _then) =
      _$WavesErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$WavesErrorCopyWithImpl<$Res> implements $WavesErrorCopyWith<$Res> {
  _$WavesErrorCopyWithImpl(this._self, this._then);

  final WavesError _self;
  final $Res Function(WavesError) _then;

  /// Create a copy of WavesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(WavesError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
