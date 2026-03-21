// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChatState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChatState()';
  }
}

/// @nodoc
class $ChatStateCopyWith<$Res> {
  $ChatStateCopyWith(ChatState _, $Res Function(ChatState) __);
}

/// Adds pattern-matching-related methods to [ChatState].
extension ChatStatePatterns on ChatState {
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
    TResult Function(ChatInitial value)? initial,
    TResult Function(ChatLoading value)? loading,
    TResult Function(ChatLoaded value)? loaded,
    TResult Function(ChatError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ChatInitial() when initial != null:
        return initial(_that);
      case ChatLoading() when loading != null:
        return loading(_that);
      case ChatLoaded() when loaded != null:
        return loaded(_that);
      case ChatError() when error != null:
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
    required TResult Function(ChatInitial value) initial,
    required TResult Function(ChatLoading value) loading,
    required TResult Function(ChatLoaded value) loaded,
    required TResult Function(ChatError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case ChatInitial():
        return initial(_that);
      case ChatLoading():
        return loading(_that);
      case ChatLoaded():
        return loaded(_that);
      case ChatError():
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
    TResult? Function(ChatInitial value)? initial,
    TResult? Function(ChatLoading value)? loading,
    TResult? Function(ChatLoaded value)? loaded,
    TResult? Function(ChatError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case ChatInitial() when initial != null:
        return initial(_that);
      case ChatLoading() when loading != null:
        return loading(_that);
      case ChatLoaded() when loaded != null:
        return loaded(_that);
      case ChatError() when error != null:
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
    TResult Function(List<MessageModel> messages, ChatSession chatSession,
            bool isReadOnly, bool isWindingDown, bool isSending, bool hasMore)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case ChatInitial() when initial != null:
        return initial();
      case ChatLoading() when loading != null:
        return loading();
      case ChatLoaded() when loaded != null:
        return loaded(_that.messages, _that.chatSession, _that.isReadOnly,
            _that.isWindingDown, _that.isSending, _that.hasMore);
      case ChatError() when error != null:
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
    required TResult Function(
            List<MessageModel> messages,
            ChatSession chatSession,
            bool isReadOnly,
            bool isWindingDown,
            bool isSending,
            bool hasMore)
        loaded,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case ChatInitial():
        return initial();
      case ChatLoading():
        return loading();
      case ChatLoaded():
        return loaded(_that.messages, _that.chatSession, _that.isReadOnly,
            _that.isWindingDown, _that.isSending, _that.hasMore);
      case ChatError():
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
    TResult? Function(List<MessageModel> messages, ChatSession chatSession,
            bool isReadOnly, bool isWindingDown, bool isSending, bool hasMore)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case ChatInitial() when initial != null:
        return initial();
      case ChatLoading() when loading != null:
        return loading();
      case ChatLoaded() when loaded != null:
        return loaded(_that.messages, _that.chatSession, _that.isReadOnly,
            _that.isWindingDown, _that.isSending, _that.hasMore);
      case ChatError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class ChatInitial implements ChatState {
  const ChatInitial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChatInitial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChatState.initial()';
  }
}

/// @nodoc

class ChatLoading implements ChatState {
  const ChatLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChatLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChatState.loading()';
  }
}

/// @nodoc

class ChatLoaded implements ChatState {
  const ChatLoaded(
      {required final List<MessageModel> messages,
      required this.chatSession,
      required this.isReadOnly,
      required this.isWindingDown,
      required this.isSending,
      required this.hasMore})
      : _messages = messages;

  final List<MessageModel> _messages;
  List<MessageModel> get messages {
    if (_messages is EqualUnmodifiableListView) return _messages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_messages);
  }

  final ChatSession chatSession;
  final bool isReadOnly;
  final bool isWindingDown;
  final bool isSending;
  final bool hasMore;

  /// Create a copy of ChatState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatLoadedCopyWith<ChatLoaded> get copyWith =>
      _$ChatLoadedCopyWithImpl<ChatLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatLoaded &&
            const DeepCollectionEquality().equals(other._messages, _messages) &&
            (identical(other.chatSession, chatSession) ||
                other.chatSession == chatSession) &&
            (identical(other.isReadOnly, isReadOnly) ||
                other.isReadOnly == isReadOnly) &&
            (identical(other.isWindingDown, isWindingDown) ||
                other.isWindingDown == isWindingDown) &&
            (identical(other.isSending, isSending) ||
                other.isSending == isSending) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_messages),
      chatSession,
      isReadOnly,
      isWindingDown,
      isSending,
      hasMore);

  @override
  String toString() {
    return 'ChatState.loaded(messages: $messages, chatSession: $chatSession, isReadOnly: $isReadOnly, isWindingDown: $isWindingDown, isSending: $isSending, hasMore: $hasMore)';
  }
}

/// @nodoc
abstract mixin class $ChatLoadedCopyWith<$Res>
    implements $ChatStateCopyWith<$Res> {
  factory $ChatLoadedCopyWith(
          ChatLoaded value, $Res Function(ChatLoaded) _then) =
      _$ChatLoadedCopyWithImpl;
  @useResult
  $Res call(
      {List<MessageModel> messages,
      ChatSession chatSession,
      bool isReadOnly,
      bool isWindingDown,
      bool isSending,
      bool hasMore});

  $ChatSessionCopyWith<$Res> get chatSession;
}

/// @nodoc
class _$ChatLoadedCopyWithImpl<$Res> implements $ChatLoadedCopyWith<$Res> {
  _$ChatLoadedCopyWithImpl(this._self, this._then);

  final ChatLoaded _self;
  final $Res Function(ChatLoaded) _then;

  /// Create a copy of ChatState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? messages = null,
    Object? chatSession = null,
    Object? isReadOnly = null,
    Object? isWindingDown = null,
    Object? isSending = null,
    Object? hasMore = null,
  }) {
    return _then(ChatLoaded(
      messages: null == messages
          ? _self._messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<MessageModel>,
      chatSession: null == chatSession
          ? _self.chatSession
          : chatSession // ignore: cast_nullable_to_non_nullable
              as ChatSession,
      isReadOnly: null == isReadOnly
          ? _self.isReadOnly
          : isReadOnly // ignore: cast_nullable_to_non_nullable
              as bool,
      isWindingDown: null == isWindingDown
          ? _self.isWindingDown
          : isWindingDown // ignore: cast_nullable_to_non_nullable
              as bool,
      isSending: null == isSending
          ? _self.isSending
          : isSending // ignore: cast_nullable_to_non_nullable
              as bool,
      hasMore: null == hasMore
          ? _self.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of ChatState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChatSessionCopyWith<$Res> get chatSession {
    return $ChatSessionCopyWith<$Res>(_self.chatSession, (value) {
      return _then(_self.copyWith(chatSession: value));
    });
  }
}

/// @nodoc

class ChatError implements ChatState {
  const ChatError(this.message);

  final String message;

  /// Create a copy of ChatState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatErrorCopyWith<ChatError> get copyWith =>
      _$ChatErrorCopyWithImpl<ChatError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'ChatState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class $ChatErrorCopyWith<$Res>
    implements $ChatStateCopyWith<$Res> {
  factory $ChatErrorCopyWith(ChatError value, $Res Function(ChatError) _then) =
      _$ChatErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$ChatErrorCopyWithImpl<$Res> implements $ChatErrorCopyWith<$Res> {
  _$ChatErrorCopyWithImpl(this._self, this._then);

  final ChatError _self;
  final $Res Function(ChatError) _then;

  /// Create a copy of ChatState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(ChatError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
