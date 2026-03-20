// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wave_action_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WaveActionState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WaveActionState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'WaveActionState()';
  }
}

/// @nodoc
class $WaveActionStateCopyWith<$Res> {
  $WaveActionStateCopyWith(
      WaveActionState _, $Res Function(WaveActionState) __);
}

/// Adds pattern-matching-related methods to [WaveActionState].
extension WaveActionStatePatterns on WaveActionState {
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
    TResult Function(WaveActionIdle value)? idle,
    TResult Function(WaveActionSending value)? sending,
    TResult Function(WaveActionSent value)? sent,
    TResult Function(WaveActionError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case WaveActionIdle() when idle != null:
        return idle(_that);
      case WaveActionSending() when sending != null:
        return sending(_that);
      case WaveActionSent() when sent != null:
        return sent(_that);
      case WaveActionError() when error != null:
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
    required TResult Function(WaveActionIdle value) idle,
    required TResult Function(WaveActionSending value) sending,
    required TResult Function(WaveActionSent value) sent,
    required TResult Function(WaveActionError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case WaveActionIdle():
        return idle(_that);
      case WaveActionSending():
        return sending(_that);
      case WaveActionSent():
        return sent(_that);
      case WaveActionError():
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
    TResult? Function(WaveActionIdle value)? idle,
    TResult? Function(WaveActionSending value)? sending,
    TResult? Function(WaveActionSent value)? sent,
    TResult? Function(WaveActionError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case WaveActionIdle() when idle != null:
        return idle(_that);
      case WaveActionSending() when sending != null:
        return sending(_that);
      case WaveActionSent() when sent != null:
        return sent(_that);
      case WaveActionError() when error != null:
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
    TResult Function()? idle,
    TResult Function()? sending,
    TResult Function(WaveModel wave)? sent,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case WaveActionIdle() when idle != null:
        return idle();
      case WaveActionSending() when sending != null:
        return sending();
      case WaveActionSent() when sent != null:
        return sent(_that.wave);
      case WaveActionError() when error != null:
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
    required TResult Function() idle,
    required TResult Function() sending,
    required TResult Function(WaveModel wave) sent,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case WaveActionIdle():
        return idle();
      case WaveActionSending():
        return sending();
      case WaveActionSent():
        return sent(_that.wave);
      case WaveActionError():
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
    TResult? Function()? idle,
    TResult? Function()? sending,
    TResult? Function(WaveModel wave)? sent,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case WaveActionIdle() when idle != null:
        return idle();
      case WaveActionSending() when sending != null:
        return sending();
      case WaveActionSent() when sent != null:
        return sent(_that.wave);
      case WaveActionError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class WaveActionIdle implements WaveActionState {
  const WaveActionIdle();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WaveActionIdle);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'WaveActionState.idle()';
  }
}

/// @nodoc

class WaveActionSending implements WaveActionState {
  const WaveActionSending();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WaveActionSending);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'WaveActionState.sending()';
  }
}

/// @nodoc

class WaveActionSent implements WaveActionState {
  const WaveActionSent(this.wave);

  final WaveModel wave;

  /// Create a copy of WaveActionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WaveActionSentCopyWith<WaveActionSent> get copyWith =>
      _$WaveActionSentCopyWithImpl<WaveActionSent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WaveActionSent &&
            (identical(other.wave, wave) || other.wave == wave));
  }

  @override
  int get hashCode => Object.hash(runtimeType, wave);

  @override
  String toString() {
    return 'WaveActionState.sent(wave: $wave)';
  }
}

/// @nodoc
abstract mixin class $WaveActionSentCopyWith<$Res>
    implements $WaveActionStateCopyWith<$Res> {
  factory $WaveActionSentCopyWith(
          WaveActionSent value, $Res Function(WaveActionSent) _then) =
      _$WaveActionSentCopyWithImpl;
  @useResult
  $Res call({WaveModel wave});

  $WaveModelCopyWith<$Res> get wave;
}

/// @nodoc
class _$WaveActionSentCopyWithImpl<$Res>
    implements $WaveActionSentCopyWith<$Res> {
  _$WaveActionSentCopyWithImpl(this._self, this._then);

  final WaveActionSent _self;
  final $Res Function(WaveActionSent) _then;

  /// Create a copy of WaveActionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? wave = null,
  }) {
    return _then(WaveActionSent(
      null == wave
          ? _self.wave
          : wave // ignore: cast_nullable_to_non_nullable
              as WaveModel,
    ));
  }

  /// Create a copy of WaveActionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WaveModelCopyWith<$Res> get wave {
    return $WaveModelCopyWith<$Res>(_self.wave, (value) {
      return _then(_self.copyWith(wave: value));
    });
  }
}

/// @nodoc

class WaveActionError implements WaveActionState {
  const WaveActionError(this.message);

  final String message;

  /// Create a copy of WaveActionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WaveActionErrorCopyWith<WaveActionError> get copyWith =>
      _$WaveActionErrorCopyWithImpl<WaveActionError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WaveActionError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'WaveActionState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class $WaveActionErrorCopyWith<$Res>
    implements $WaveActionStateCopyWith<$Res> {
  factory $WaveActionErrorCopyWith(
          WaveActionError value, $Res Function(WaveActionError) _then) =
      _$WaveActionErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$WaveActionErrorCopyWithImpl<$Res>
    implements $WaveActionErrorCopyWith<$Res> {
  _$WaveActionErrorCopyWithImpl(this._self, this._then);

  final WaveActionError _self;
  final $Res Function(WaveActionError) _then;

  /// Create a copy of WaveActionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(WaveActionError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
