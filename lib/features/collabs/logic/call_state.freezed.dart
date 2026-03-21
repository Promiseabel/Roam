// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'call_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CallState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CallState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CallState()';
  }
}

/// @nodoc
class $CallStateCopyWith<$Res> {
  $CallStateCopyWith(CallState _, $Res Function(CallState) __);
}

/// Adds pattern-matching-related methods to [CallState].
extension CallStatePatterns on CallState {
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
    TResult Function(CallIdle value)? idle,
    TResult Function(CallConnecting value)? connecting,
    TResult Function(CallInCall value)? inCall,
    TResult Function(CallEnded value)? ended,
    TResult Function(CallError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CallIdle() when idle != null:
        return idle(_that);
      case CallConnecting() when connecting != null:
        return connecting(_that);
      case CallInCall() when inCall != null:
        return inCall(_that);
      case CallEnded() when ended != null:
        return ended(_that);
      case CallError() when error != null:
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
    required TResult Function(CallIdle value) idle,
    required TResult Function(CallConnecting value) connecting,
    required TResult Function(CallInCall value) inCall,
    required TResult Function(CallEnded value) ended,
    required TResult Function(CallError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case CallIdle():
        return idle(_that);
      case CallConnecting():
        return connecting(_that);
      case CallInCall():
        return inCall(_that);
      case CallEnded():
        return ended(_that);
      case CallError():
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
    TResult? Function(CallIdle value)? idle,
    TResult? Function(CallConnecting value)? connecting,
    TResult? Function(CallInCall value)? inCall,
    TResult? Function(CallEnded value)? ended,
    TResult? Function(CallError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case CallIdle() when idle != null:
        return idle(_that);
      case CallConnecting() when connecting != null:
        return connecting(_that);
      case CallInCall() when inCall != null:
        return inCall(_that);
      case CallEnded() when ended != null:
        return ended(_that);
      case CallError() when error != null:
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
    TResult Function()? connecting,
    TResult Function(String partnerName, bool isVideo, int durationSeconds,
            bool isMuted, bool isSpeakerOn, bool isCameraOn, int? remoteUid)?
        inCall,
    TResult Function()? ended,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case CallIdle() when idle != null:
        return idle();
      case CallConnecting() when connecting != null:
        return connecting();
      case CallInCall() when inCall != null:
        return inCall(
            _that.partnerName,
            _that.isVideo,
            _that.durationSeconds,
            _that.isMuted,
            _that.isSpeakerOn,
            _that.isCameraOn,
            _that.remoteUid);
      case CallEnded() when ended != null:
        return ended();
      case CallError() when error != null:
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
    required TResult Function() connecting,
    required TResult Function(
            String partnerName,
            bool isVideo,
            int durationSeconds,
            bool isMuted,
            bool isSpeakerOn,
            bool isCameraOn,
            int? remoteUid)
        inCall,
    required TResult Function() ended,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case CallIdle():
        return idle();
      case CallConnecting():
        return connecting();
      case CallInCall():
        return inCall(
            _that.partnerName,
            _that.isVideo,
            _that.durationSeconds,
            _that.isMuted,
            _that.isSpeakerOn,
            _that.isCameraOn,
            _that.remoteUid);
      case CallEnded():
        return ended();
      case CallError():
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
    TResult? Function()? connecting,
    TResult? Function(String partnerName, bool isVideo, int durationSeconds,
            bool isMuted, bool isSpeakerOn, bool isCameraOn, int? remoteUid)?
        inCall,
    TResult? Function()? ended,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case CallIdle() when idle != null:
        return idle();
      case CallConnecting() when connecting != null:
        return connecting();
      case CallInCall() when inCall != null:
        return inCall(
            _that.partnerName,
            _that.isVideo,
            _that.durationSeconds,
            _that.isMuted,
            _that.isSpeakerOn,
            _that.isCameraOn,
            _that.remoteUid);
      case CallEnded() when ended != null:
        return ended();
      case CallError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class CallIdle implements CallState {
  const CallIdle();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CallIdle);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CallState.idle()';
  }
}

/// @nodoc

class CallConnecting implements CallState {
  const CallConnecting();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CallConnecting);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CallState.connecting()';
  }
}

/// @nodoc

class CallInCall implements CallState {
  const CallInCall(
      {required this.partnerName,
      required this.isVideo,
      required this.durationSeconds,
      required this.isMuted,
      required this.isSpeakerOn,
      required this.isCameraOn,
      this.remoteUid});

  final String partnerName;
  final bool isVideo;
  final int durationSeconds;
  final bool isMuted;
  final bool isSpeakerOn;
  final bool isCameraOn;
  final int? remoteUid;

  /// Create a copy of CallState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CallInCallCopyWith<CallInCall> get copyWith =>
      _$CallInCallCopyWithImpl<CallInCall>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CallInCall &&
            (identical(other.partnerName, partnerName) ||
                other.partnerName == partnerName) &&
            (identical(other.isVideo, isVideo) || other.isVideo == isVideo) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.isMuted, isMuted) || other.isMuted == isMuted) &&
            (identical(other.isSpeakerOn, isSpeakerOn) ||
                other.isSpeakerOn == isSpeakerOn) &&
            (identical(other.isCameraOn, isCameraOn) ||
                other.isCameraOn == isCameraOn) &&
            (identical(other.remoteUid, remoteUid) ||
                other.remoteUid == remoteUid));
  }

  @override
  int get hashCode => Object.hash(runtimeType, partnerName, isVideo,
      durationSeconds, isMuted, isSpeakerOn, isCameraOn, remoteUid);

  @override
  String toString() {
    return 'CallState.inCall(partnerName: $partnerName, isVideo: $isVideo, durationSeconds: $durationSeconds, isMuted: $isMuted, isSpeakerOn: $isSpeakerOn, isCameraOn: $isCameraOn, remoteUid: $remoteUid)';
  }
}

/// @nodoc
abstract mixin class $CallInCallCopyWith<$Res>
    implements $CallStateCopyWith<$Res> {
  factory $CallInCallCopyWith(
          CallInCall value, $Res Function(CallInCall) _then) =
      _$CallInCallCopyWithImpl;
  @useResult
  $Res call(
      {String partnerName,
      bool isVideo,
      int durationSeconds,
      bool isMuted,
      bool isSpeakerOn,
      bool isCameraOn,
      int? remoteUid});
}

/// @nodoc
class _$CallInCallCopyWithImpl<$Res> implements $CallInCallCopyWith<$Res> {
  _$CallInCallCopyWithImpl(this._self, this._then);

  final CallInCall _self;
  final $Res Function(CallInCall) _then;

  /// Create a copy of CallState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? partnerName = null,
    Object? isVideo = null,
    Object? durationSeconds = null,
    Object? isMuted = null,
    Object? isSpeakerOn = null,
    Object? isCameraOn = null,
    Object? remoteUid = freezed,
  }) {
    return _then(CallInCall(
      partnerName: null == partnerName
          ? _self.partnerName
          : partnerName // ignore: cast_nullable_to_non_nullable
              as String,
      isVideo: null == isVideo
          ? _self.isVideo
          : isVideo // ignore: cast_nullable_to_non_nullable
              as bool,
      durationSeconds: null == durationSeconds
          ? _self.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      isMuted: null == isMuted
          ? _self.isMuted
          : isMuted // ignore: cast_nullable_to_non_nullable
              as bool,
      isSpeakerOn: null == isSpeakerOn
          ? _self.isSpeakerOn
          : isSpeakerOn // ignore: cast_nullable_to_non_nullable
              as bool,
      isCameraOn: null == isCameraOn
          ? _self.isCameraOn
          : isCameraOn // ignore: cast_nullable_to_non_nullable
              as bool,
      remoteUid: freezed == remoteUid
          ? _self.remoteUid
          : remoteUid // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class CallEnded implements CallState {
  const CallEnded();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CallEnded);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CallState.ended()';
  }
}

/// @nodoc

class CallError implements CallState {
  const CallError(this.message);

  final String message;

  /// Create a copy of CallState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CallErrorCopyWith<CallError> get copyWith =>
      _$CallErrorCopyWithImpl<CallError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CallError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'CallState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class $CallErrorCopyWith<$Res>
    implements $CallStateCopyWith<$Res> {
  factory $CallErrorCopyWith(CallError value, $Res Function(CallError) _then) =
      _$CallErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$CallErrorCopyWithImpl<$Res> implements $CallErrorCopyWith<$Res> {
  _$CallErrorCopyWithImpl(this._self, this._then);

  final CallError _self;
  final $Res Function(CallError) _then;

  /// Create a copy of CallState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(CallError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
