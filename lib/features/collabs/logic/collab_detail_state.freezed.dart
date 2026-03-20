// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'collab_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CollabDetailState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CollabDetailState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CollabDetailState()';
  }
}

/// @nodoc
class $CollabDetailStateCopyWith<$Res> {
  $CollabDetailStateCopyWith(
      CollabDetailState _, $Res Function(CollabDetailState) __);
}

/// Adds pattern-matching-related methods to [CollabDetailState].
extension CollabDetailStatePatterns on CollabDetailState {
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
    TResult Function(CollabDetailLoading value)? loading,
    TResult Function(CollabDetailLoaded value)? loaded,
    TResult Function(CollabDetailConfirming value)? confirming,
    TResult Function(CollabDetailConfirmed value)? confirmed,
    TResult Function(CollabDetailDeclined value)? declined,
    TResult Function(CollabDetailError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CollabDetailLoading() when loading != null:
        return loading(_that);
      case CollabDetailLoaded() when loaded != null:
        return loaded(_that);
      case CollabDetailConfirming() when confirming != null:
        return confirming(_that);
      case CollabDetailConfirmed() when confirmed != null:
        return confirmed(_that);
      case CollabDetailDeclined() when declined != null:
        return declined(_that);
      case CollabDetailError() when error != null:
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
    required TResult Function(CollabDetailLoading value) loading,
    required TResult Function(CollabDetailLoaded value) loaded,
    required TResult Function(CollabDetailConfirming value) confirming,
    required TResult Function(CollabDetailConfirmed value) confirmed,
    required TResult Function(CollabDetailDeclined value) declined,
    required TResult Function(CollabDetailError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case CollabDetailLoading():
        return loading(_that);
      case CollabDetailLoaded():
        return loaded(_that);
      case CollabDetailConfirming():
        return confirming(_that);
      case CollabDetailConfirmed():
        return confirmed(_that);
      case CollabDetailDeclined():
        return declined(_that);
      case CollabDetailError():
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
    TResult? Function(CollabDetailLoading value)? loading,
    TResult? Function(CollabDetailLoaded value)? loaded,
    TResult? Function(CollabDetailConfirming value)? confirming,
    TResult? Function(CollabDetailConfirmed value)? confirmed,
    TResult? Function(CollabDetailDeclined value)? declined,
    TResult? Function(CollabDetailError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case CollabDetailLoading() when loading != null:
        return loading(_that);
      case CollabDetailLoaded() when loaded != null:
        return loaded(_that);
      case CollabDetailConfirming() when confirming != null:
        return confirming(_that);
      case CollabDetailConfirmed() when confirmed != null:
        return confirmed(_that);
      case CollabDetailDeclined() when declined != null:
        return declined(_that);
      case CollabDetailError() when error != null:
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
    TResult Function()? loading,
    TResult Function(CollabModel collab)? loaded,
    TResult Function()? confirming,
    TResult Function(CollabModel collab)? confirmed,
    TResult Function()? declined,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CollabDetailLoading() when loading != null:
        return loading();
      case CollabDetailLoaded() when loaded != null:
        return loaded(_that.collab);
      case CollabDetailConfirming() when confirming != null:
        return confirming();
      case CollabDetailConfirmed() when confirmed != null:
        return confirmed(_that.collab);
      case CollabDetailDeclined() when declined != null:
        return declined();
      case CollabDetailError() when error != null:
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
    required TResult Function() loading,
    required TResult Function(CollabModel collab) loaded,
    required TResult Function() confirming,
    required TResult Function(CollabModel collab) confirmed,
    required TResult Function() declined,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case CollabDetailLoading():
        return loading();
      case CollabDetailLoaded():
        return loaded(_that.collab);
      case CollabDetailConfirming():
        return confirming();
      case CollabDetailConfirmed():
        return confirmed(_that.collab);
      case CollabDetailDeclined():
        return declined();
      case CollabDetailError():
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
    TResult? Function()? loading,
    TResult? Function(CollabModel collab)? loaded,
    TResult? Function()? confirming,
    TResult? Function(CollabModel collab)? confirmed,
    TResult? Function()? declined,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case CollabDetailLoading() when loading != null:
        return loading();
      case CollabDetailLoaded() when loaded != null:
        return loaded(_that.collab);
      case CollabDetailConfirming() when confirming != null:
        return confirming();
      case CollabDetailConfirmed() when confirmed != null:
        return confirmed(_that.collab);
      case CollabDetailDeclined() when declined != null:
        return declined();
      case CollabDetailError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class CollabDetailLoading implements CollabDetailState {
  const CollabDetailLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CollabDetailLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CollabDetailState.loading()';
  }
}

/// @nodoc

class CollabDetailLoaded implements CollabDetailState {
  const CollabDetailLoaded(this.collab);

  final CollabModel collab;

  /// Create a copy of CollabDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CollabDetailLoadedCopyWith<CollabDetailLoaded> get copyWith =>
      _$CollabDetailLoadedCopyWithImpl<CollabDetailLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CollabDetailLoaded &&
            (identical(other.collab, collab) || other.collab == collab));
  }

  @override
  int get hashCode => Object.hash(runtimeType, collab);

  @override
  String toString() {
    return 'CollabDetailState.loaded(collab: $collab)';
  }
}

/// @nodoc
abstract mixin class $CollabDetailLoadedCopyWith<$Res>
    implements $CollabDetailStateCopyWith<$Res> {
  factory $CollabDetailLoadedCopyWith(
          CollabDetailLoaded value, $Res Function(CollabDetailLoaded) _then) =
      _$CollabDetailLoadedCopyWithImpl;
  @useResult
  $Res call({CollabModel collab});

  $CollabModelCopyWith<$Res> get collab;
}

/// @nodoc
class _$CollabDetailLoadedCopyWithImpl<$Res>
    implements $CollabDetailLoadedCopyWith<$Res> {
  _$CollabDetailLoadedCopyWithImpl(this._self, this._then);

  final CollabDetailLoaded _self;
  final $Res Function(CollabDetailLoaded) _then;

  /// Create a copy of CollabDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? collab = null,
  }) {
    return _then(CollabDetailLoaded(
      null == collab
          ? _self.collab
          : collab // ignore: cast_nullable_to_non_nullable
              as CollabModel,
    ));
  }

  /// Create a copy of CollabDetailState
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

class CollabDetailConfirming implements CollabDetailState {
  const CollabDetailConfirming();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CollabDetailConfirming);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CollabDetailState.confirming()';
  }
}

/// @nodoc

class CollabDetailConfirmed implements CollabDetailState {
  const CollabDetailConfirmed(this.collab);

  final CollabModel collab;

  /// Create a copy of CollabDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CollabDetailConfirmedCopyWith<CollabDetailConfirmed> get copyWith =>
      _$CollabDetailConfirmedCopyWithImpl<CollabDetailConfirmed>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CollabDetailConfirmed &&
            (identical(other.collab, collab) || other.collab == collab));
  }

  @override
  int get hashCode => Object.hash(runtimeType, collab);

  @override
  String toString() {
    return 'CollabDetailState.confirmed(collab: $collab)';
  }
}

/// @nodoc
abstract mixin class $CollabDetailConfirmedCopyWith<$Res>
    implements $CollabDetailStateCopyWith<$Res> {
  factory $CollabDetailConfirmedCopyWith(CollabDetailConfirmed value,
          $Res Function(CollabDetailConfirmed) _then) =
      _$CollabDetailConfirmedCopyWithImpl;
  @useResult
  $Res call({CollabModel collab});

  $CollabModelCopyWith<$Res> get collab;
}

/// @nodoc
class _$CollabDetailConfirmedCopyWithImpl<$Res>
    implements $CollabDetailConfirmedCopyWith<$Res> {
  _$CollabDetailConfirmedCopyWithImpl(this._self, this._then);

  final CollabDetailConfirmed _self;
  final $Res Function(CollabDetailConfirmed) _then;

  /// Create a copy of CollabDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? collab = null,
  }) {
    return _then(CollabDetailConfirmed(
      null == collab
          ? _self.collab
          : collab // ignore: cast_nullable_to_non_nullable
              as CollabModel,
    ));
  }

  /// Create a copy of CollabDetailState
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

class CollabDetailDeclined implements CollabDetailState {
  const CollabDetailDeclined();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CollabDetailDeclined);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CollabDetailState.declined()';
  }
}

/// @nodoc

class CollabDetailError implements CollabDetailState {
  const CollabDetailError(this.message);

  final String message;

  /// Create a copy of CollabDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CollabDetailErrorCopyWith<CollabDetailError> get copyWith =>
      _$CollabDetailErrorCopyWithImpl<CollabDetailError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CollabDetailError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'CollabDetailState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class $CollabDetailErrorCopyWith<$Res>
    implements $CollabDetailStateCopyWith<$Res> {
  factory $CollabDetailErrorCopyWith(
          CollabDetailError value, $Res Function(CollabDetailError) _then) =
      _$CollabDetailErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$CollabDetailErrorCopyWithImpl<$Res>
    implements $CollabDetailErrorCopyWith<$Res> {
  _$CollabDetailErrorCopyWithImpl(this._self, this._then);

  final CollabDetailError _self;
  final $Res Function(CollabDetailError) _then;

  /// Create a copy of CollabDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(CollabDetailError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
