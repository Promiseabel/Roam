// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'check_in_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CheckInState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CheckInState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CheckInState()';
  }
}

/// @nodoc
class $CheckInStateCopyWith<$Res> {
  $CheckInStateCopyWith(CheckInState _, $Res Function(CheckInState) __);
}

/// Adds pattern-matching-related methods to [CheckInState].
extension CheckInStatePatterns on CheckInState {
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
    TResult Function(CheckInInitial value)? initial,
    TResult Function(CheckInSelectingVibe value)? selectingVibe,
    TResult Function(CheckInCheckingIn value)? checkingIn,
    TResult Function(CheckInCheckedIn value)? checkedIn,
    TResult Function(CheckInError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CheckInInitial() when initial != null:
        return initial(_that);
      case CheckInSelectingVibe() when selectingVibe != null:
        return selectingVibe(_that);
      case CheckInCheckingIn() when checkingIn != null:
        return checkingIn(_that);
      case CheckInCheckedIn() when checkedIn != null:
        return checkedIn(_that);
      case CheckInError() when error != null:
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
    required TResult Function(CheckInInitial value) initial,
    required TResult Function(CheckInSelectingVibe value) selectingVibe,
    required TResult Function(CheckInCheckingIn value) checkingIn,
    required TResult Function(CheckInCheckedIn value) checkedIn,
    required TResult Function(CheckInError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case CheckInInitial():
        return initial(_that);
      case CheckInSelectingVibe():
        return selectingVibe(_that);
      case CheckInCheckingIn():
        return checkingIn(_that);
      case CheckInCheckedIn():
        return checkedIn(_that);
      case CheckInError():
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
    TResult? Function(CheckInInitial value)? initial,
    TResult? Function(CheckInSelectingVibe value)? selectingVibe,
    TResult? Function(CheckInCheckingIn value)? checkingIn,
    TResult? Function(CheckInCheckedIn value)? checkedIn,
    TResult? Function(CheckInError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case CheckInInitial() when initial != null:
        return initial(_that);
      case CheckInSelectingVibe() when selectingVibe != null:
        return selectingVibe(_that);
      case CheckInCheckingIn() when checkingIn != null:
        return checkingIn(_that);
      case CheckInCheckedIn() when checkedIn != null:
        return checkedIn(_that);
      case CheckInError() when error != null:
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
    TResult Function(VenueModel venue)? selectingVibe,
    TResult Function()? checkingIn,
    TResult Function(CheckInModel checkIn)? checkedIn,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CheckInInitial() when initial != null:
        return initial();
      case CheckInSelectingVibe() when selectingVibe != null:
        return selectingVibe(_that.venue);
      case CheckInCheckingIn() when checkingIn != null:
        return checkingIn();
      case CheckInCheckedIn() when checkedIn != null:
        return checkedIn(_that.checkIn);
      case CheckInError() when error != null:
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
    required TResult Function(VenueModel venue) selectingVibe,
    required TResult Function() checkingIn,
    required TResult Function(CheckInModel checkIn) checkedIn,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case CheckInInitial():
        return initial();
      case CheckInSelectingVibe():
        return selectingVibe(_that.venue);
      case CheckInCheckingIn():
        return checkingIn();
      case CheckInCheckedIn():
        return checkedIn(_that.checkIn);
      case CheckInError():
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
    TResult? Function(VenueModel venue)? selectingVibe,
    TResult? Function()? checkingIn,
    TResult? Function(CheckInModel checkIn)? checkedIn,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case CheckInInitial() when initial != null:
        return initial();
      case CheckInSelectingVibe() when selectingVibe != null:
        return selectingVibe(_that.venue);
      case CheckInCheckingIn() when checkingIn != null:
        return checkingIn();
      case CheckInCheckedIn() when checkedIn != null:
        return checkedIn(_that.checkIn);
      case CheckInError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class CheckInInitial implements CheckInState {
  const CheckInInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CheckInInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CheckInState.initial()';
  }
}

/// @nodoc

class CheckInSelectingVibe implements CheckInState {
  const CheckInSelectingVibe({required this.venue});

  final VenueModel venue;

  /// Create a copy of CheckInState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CheckInSelectingVibeCopyWith<CheckInSelectingVibe> get copyWith =>
      _$CheckInSelectingVibeCopyWithImpl<CheckInSelectingVibe>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CheckInSelectingVibe &&
            (identical(other.venue, venue) || other.venue == venue));
  }

  @override
  int get hashCode => Object.hash(runtimeType, venue);

  @override
  String toString() {
    return 'CheckInState.selectingVibe(venue: $venue)';
  }
}

/// @nodoc
abstract mixin class $CheckInSelectingVibeCopyWith<$Res>
    implements $CheckInStateCopyWith<$Res> {
  factory $CheckInSelectingVibeCopyWith(CheckInSelectingVibe value,
          $Res Function(CheckInSelectingVibe) _then) =
      _$CheckInSelectingVibeCopyWithImpl;
  @useResult
  $Res call({VenueModel venue});

  $VenueModelCopyWith<$Res> get venue;
}

/// @nodoc
class _$CheckInSelectingVibeCopyWithImpl<$Res>
    implements $CheckInSelectingVibeCopyWith<$Res> {
  _$CheckInSelectingVibeCopyWithImpl(this._self, this._then);

  final CheckInSelectingVibe _self;
  final $Res Function(CheckInSelectingVibe) _then;

  /// Create a copy of CheckInState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? venue = null,
  }) {
    return _then(CheckInSelectingVibe(
      venue: null == venue
          ? _self.venue
          : venue // ignore: cast_nullable_to_non_nullable
              as VenueModel,
    ));
  }

  /// Create a copy of CheckInState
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

class CheckInCheckingIn implements CheckInState {
  const CheckInCheckingIn();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CheckInCheckingIn);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CheckInState.checkingIn()';
  }
}

/// @nodoc

class CheckInCheckedIn implements CheckInState {
  const CheckInCheckedIn({required this.checkIn});

  final CheckInModel checkIn;

  /// Create a copy of CheckInState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CheckInCheckedInCopyWith<CheckInCheckedIn> get copyWith =>
      _$CheckInCheckedInCopyWithImpl<CheckInCheckedIn>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CheckInCheckedIn &&
            (identical(other.checkIn, checkIn) || other.checkIn == checkIn));
  }

  @override
  int get hashCode => Object.hash(runtimeType, checkIn);

  @override
  String toString() {
    return 'CheckInState.checkedIn(checkIn: $checkIn)';
  }
}

/// @nodoc
abstract mixin class $CheckInCheckedInCopyWith<$Res>
    implements $CheckInStateCopyWith<$Res> {
  factory $CheckInCheckedInCopyWith(
          CheckInCheckedIn value, $Res Function(CheckInCheckedIn) _then) =
      _$CheckInCheckedInCopyWithImpl;
  @useResult
  $Res call({CheckInModel checkIn});

  $CheckInModelCopyWith<$Res> get checkIn;
}

/// @nodoc
class _$CheckInCheckedInCopyWithImpl<$Res>
    implements $CheckInCheckedInCopyWith<$Res> {
  _$CheckInCheckedInCopyWithImpl(this._self, this._then);

  final CheckInCheckedIn _self;
  final $Res Function(CheckInCheckedIn) _then;

  /// Create a copy of CheckInState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? checkIn = null,
  }) {
    return _then(CheckInCheckedIn(
      checkIn: null == checkIn
          ? _self.checkIn
          : checkIn // ignore: cast_nullable_to_non_nullable
              as CheckInModel,
    ));
  }

  /// Create a copy of CheckInState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CheckInModelCopyWith<$Res> get checkIn {
    return $CheckInModelCopyWith<$Res>(_self.checkIn, (value) {
      return _then(_self.copyWith(checkIn: value));
    });
  }
}

/// @nodoc

class CheckInError implements CheckInState {
  const CheckInError(this.message);

  final String message;

  /// Create a copy of CheckInState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CheckInErrorCopyWith<CheckInError> get copyWith =>
      _$CheckInErrorCopyWithImpl<CheckInError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CheckInError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'CheckInState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class $CheckInErrorCopyWith<$Res>
    implements $CheckInStateCopyWith<$Res> {
  factory $CheckInErrorCopyWith(
          CheckInError value, $Res Function(CheckInError) _then) =
      _$CheckInErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$CheckInErrorCopyWithImpl<$Res> implements $CheckInErrorCopyWith<$Res> {
  _$CheckInErrorCopyWithImpl(this._self, this._then);

  final CheckInError _self;
  final $Res Function(CheckInError) _then;

  /// Create a copy of CheckInState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(CheckInError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
