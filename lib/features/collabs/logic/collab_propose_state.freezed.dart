// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'collab_propose_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CollabProposeState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CollabProposeState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CollabProposeState()';
  }
}

/// @nodoc
class $CollabProposeStateCopyWith<$Res> {
  $CollabProposeStateCopyWith(
      CollabProposeState _, $Res Function(CollabProposeState) __);
}

/// Adds pattern-matching-related methods to [CollabProposeState].
extension CollabProposeStatePatterns on CollabProposeState {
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
    TResult Function(CollabProposeInitial value)? initial,
    TResult Function(CollabProposeSubmitting value)? submitting,
    TResult Function(CollabProposeSuccess value)? success,
    TResult Function(CollabProposeError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CollabProposeInitial() when initial != null:
        return initial(_that);
      case CollabProposeSubmitting() when submitting != null:
        return submitting(_that);
      case CollabProposeSuccess() when success != null:
        return success(_that);
      case CollabProposeError() when error != null:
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
    required TResult Function(CollabProposeInitial value) initial,
    required TResult Function(CollabProposeSubmitting value) submitting,
    required TResult Function(CollabProposeSuccess value) success,
    required TResult Function(CollabProposeError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case CollabProposeInitial():
        return initial(_that);
      case CollabProposeSubmitting():
        return submitting(_that);
      case CollabProposeSuccess():
        return success(_that);
      case CollabProposeError():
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
    TResult? Function(CollabProposeInitial value)? initial,
    TResult? Function(CollabProposeSubmitting value)? submitting,
    TResult? Function(CollabProposeSuccess value)? success,
    TResult? Function(CollabProposeError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case CollabProposeInitial() when initial != null:
        return initial(_that);
      case CollabProposeSubmitting() when submitting != null:
        return submitting(_that);
      case CollabProposeSuccess() when success != null:
        return success(_that);
      case CollabProposeError() when error != null:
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
    TResult Function()? submitting,
    TResult Function(CollabModel collab)? success,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CollabProposeInitial() when initial != null:
        return initial();
      case CollabProposeSubmitting() when submitting != null:
        return submitting();
      case CollabProposeSuccess() when success != null:
        return success(_that.collab);
      case CollabProposeError() when error != null:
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
    required TResult Function() submitting,
    required TResult Function(CollabModel collab) success,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case CollabProposeInitial():
        return initial();
      case CollabProposeSubmitting():
        return submitting();
      case CollabProposeSuccess():
        return success(_that.collab);
      case CollabProposeError():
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
    TResult? Function()? submitting,
    TResult? Function(CollabModel collab)? success,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case CollabProposeInitial() when initial != null:
        return initial();
      case CollabProposeSubmitting() when submitting != null:
        return submitting();
      case CollabProposeSuccess() when success != null:
        return success(_that.collab);
      case CollabProposeError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class CollabProposeInitial implements CollabProposeState {
  const CollabProposeInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CollabProposeInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CollabProposeState.initial()';
  }
}

/// @nodoc

class CollabProposeSubmitting implements CollabProposeState {
  const CollabProposeSubmitting();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CollabProposeSubmitting);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CollabProposeState.submitting()';
  }
}

/// @nodoc

class CollabProposeSuccess implements CollabProposeState {
  const CollabProposeSuccess(this.collab);

  final CollabModel collab;

  /// Create a copy of CollabProposeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CollabProposeSuccessCopyWith<CollabProposeSuccess> get copyWith =>
      _$CollabProposeSuccessCopyWithImpl<CollabProposeSuccess>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CollabProposeSuccess &&
            (identical(other.collab, collab) || other.collab == collab));
  }

  @override
  int get hashCode => Object.hash(runtimeType, collab);

  @override
  String toString() {
    return 'CollabProposeState.success(collab: $collab)';
  }
}

/// @nodoc
abstract mixin class $CollabProposeSuccessCopyWith<$Res>
    implements $CollabProposeStateCopyWith<$Res> {
  factory $CollabProposeSuccessCopyWith(CollabProposeSuccess value,
          $Res Function(CollabProposeSuccess) _then) =
      _$CollabProposeSuccessCopyWithImpl;
  @useResult
  $Res call({CollabModel collab});

  $CollabModelCopyWith<$Res> get collab;
}

/// @nodoc
class _$CollabProposeSuccessCopyWithImpl<$Res>
    implements $CollabProposeSuccessCopyWith<$Res> {
  _$CollabProposeSuccessCopyWithImpl(this._self, this._then);

  final CollabProposeSuccess _self;
  final $Res Function(CollabProposeSuccess) _then;

  /// Create a copy of CollabProposeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? collab = null,
  }) {
    return _then(CollabProposeSuccess(
      null == collab
          ? _self.collab
          : collab // ignore: cast_nullable_to_non_nullable
              as CollabModel,
    ));
  }

  /// Create a copy of CollabProposeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CollabModelCopyWith<$Res> get collab {
    return $CollabModelCopyWith<$Res>(_self.collab, (value) {
      return _then(_self.copyWith(collab: value));
    });
  }
}

/// @nodoc

class CollabProposeError implements CollabProposeState {
  const CollabProposeError(this.message);

  final String message;

  /// Create a copy of CollabProposeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CollabProposeErrorCopyWith<CollabProposeError> get copyWith =>
      _$CollabProposeErrorCopyWithImpl<CollabProposeError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CollabProposeError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'CollabProposeState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class $CollabProposeErrorCopyWith<$Res>
    implements $CollabProposeStateCopyWith<$Res> {
  factory $CollabProposeErrorCopyWith(
          CollabProposeError value, $Res Function(CollabProposeError) _then) =
      _$CollabProposeErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$CollabProposeErrorCopyWithImpl<$Res>
    implements $CollabProposeErrorCopyWith<$Res> {
  _$CollabProposeErrorCopyWithImpl(this._self, this._then);

  final CollabProposeError _self;
  final $Res Function(CollabProposeError) _then;

  /// Create a copy of CollabProposeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(CollabProposeError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
