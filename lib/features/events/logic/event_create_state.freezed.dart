// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_create_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EventCreateState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is EventCreateState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'EventCreateState()';
  }
}

/// @nodoc
class $EventCreateStateCopyWith<$Res> {
  $EventCreateStateCopyWith(
      EventCreateState _, $Res Function(EventCreateState) __);
}

/// Adds pattern-matching-related methods to [EventCreateState].
extension EventCreateStatePatterns on EventCreateState {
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
    TResult Function(EventCreateInitial value)? initial,
    TResult Function(EventCreateSubmitting value)? submitting,
    TResult Function(EventCreateSuccess value)? success,
    TResult Function(EventCreateError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case EventCreateInitial() when initial != null:
        return initial(_that);
      case EventCreateSubmitting() when submitting != null:
        return submitting(_that);
      case EventCreateSuccess() when success != null:
        return success(_that);
      case EventCreateError() when error != null:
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
    required TResult Function(EventCreateInitial value) initial,
    required TResult Function(EventCreateSubmitting value) submitting,
    required TResult Function(EventCreateSuccess value) success,
    required TResult Function(EventCreateError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case EventCreateInitial():
        return initial(_that);
      case EventCreateSubmitting():
        return submitting(_that);
      case EventCreateSuccess():
        return success(_that);
      case EventCreateError():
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
    TResult? Function(EventCreateInitial value)? initial,
    TResult? Function(EventCreateSubmitting value)? submitting,
    TResult? Function(EventCreateSuccess value)? success,
    TResult? Function(EventCreateError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case EventCreateInitial() when initial != null:
        return initial(_that);
      case EventCreateSubmitting() when submitting != null:
        return submitting(_that);
      case EventCreateSuccess() when success != null:
        return success(_that);
      case EventCreateError() when error != null:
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
    TResult Function(EventModel event)? success,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case EventCreateInitial() when initial != null:
        return initial();
      case EventCreateSubmitting() when submitting != null:
        return submitting();
      case EventCreateSuccess() when success != null:
        return success(_that.event);
      case EventCreateError() when error != null:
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
    required TResult Function(EventModel event) success,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case EventCreateInitial():
        return initial();
      case EventCreateSubmitting():
        return submitting();
      case EventCreateSuccess():
        return success(_that.event);
      case EventCreateError():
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
    TResult? Function(EventModel event)? success,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case EventCreateInitial() when initial != null:
        return initial();
      case EventCreateSubmitting() when submitting != null:
        return submitting();
      case EventCreateSuccess() when success != null:
        return success(_that.event);
      case EventCreateError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class EventCreateInitial implements EventCreateState {
  const EventCreateInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is EventCreateInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'EventCreateState.initial()';
  }
}

/// @nodoc

class EventCreateSubmitting implements EventCreateState {
  const EventCreateSubmitting();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is EventCreateSubmitting);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'EventCreateState.submitting()';
  }
}

/// @nodoc

class EventCreateSuccess implements EventCreateState {
  const EventCreateSuccess(this.event);

  final EventModel event;

  /// Create a copy of EventCreateState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EventCreateSuccessCopyWith<EventCreateSuccess> get copyWith =>
      _$EventCreateSuccessCopyWithImpl<EventCreateSuccess>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EventCreateSuccess &&
            (identical(other.event, event) || other.event == event));
  }

  @override
  int get hashCode => Object.hash(runtimeType, event);

  @override
  String toString() {
    return 'EventCreateState.success(event: $event)';
  }
}

/// @nodoc
abstract mixin class $EventCreateSuccessCopyWith<$Res>
    implements $EventCreateStateCopyWith<$Res> {
  factory $EventCreateSuccessCopyWith(
          EventCreateSuccess value, $Res Function(EventCreateSuccess) _then) =
      _$EventCreateSuccessCopyWithImpl;
  @useResult
  $Res call({EventModel event});

  $EventModelCopyWith<$Res> get event;
}

/// @nodoc
class _$EventCreateSuccessCopyWithImpl<$Res>
    implements $EventCreateSuccessCopyWith<$Res> {
  _$EventCreateSuccessCopyWithImpl(this._self, this._then);

  final EventCreateSuccess _self;
  final $Res Function(EventCreateSuccess) _then;

  /// Create a copy of EventCreateState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? event = null,
  }) {
    return _then(EventCreateSuccess(
      null == event
          ? _self.event
          : event // ignore: cast_nullable_to_non_nullable
              as EventModel,
    ));
  }

  /// Create a copy of EventCreateState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventModelCopyWith<$Res> get event {
    return $EventModelCopyWith<$Res>(_self.event, (value) {
      return _then(_self.copyWith(event: value));
    });
  }
}

/// @nodoc

class EventCreateError implements EventCreateState {
  const EventCreateError(this.message);

  final String message;

  /// Create a copy of EventCreateState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EventCreateErrorCopyWith<EventCreateError> get copyWith =>
      _$EventCreateErrorCopyWithImpl<EventCreateError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EventCreateError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'EventCreateState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class $EventCreateErrorCopyWith<$Res>
    implements $EventCreateStateCopyWith<$Res> {
  factory $EventCreateErrorCopyWith(
          EventCreateError value, $Res Function(EventCreateError) _then) =
      _$EventCreateErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$EventCreateErrorCopyWithImpl<$Res>
    implements $EventCreateErrorCopyWith<$Res> {
  _$EventCreateErrorCopyWithImpl(this._self, this._then);

  final EventCreateError _self;
  final $Res Function(EventCreateError) _then;

  /// Create a copy of EventCreateState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(EventCreateError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
