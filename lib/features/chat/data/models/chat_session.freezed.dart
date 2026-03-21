// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatSession {
  String get collabId;
  String get partnerName;
  String get collabStatus;
  String get collabWhere;
  String get collabWhen;
  String? get partnerPhotoUrl;
  String? get collabOrigin;
  DateTime? get expiresAt;

  /// Create a copy of ChatSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatSessionCopyWith<ChatSession> get copyWith =>
      _$ChatSessionCopyWithImpl<ChatSession>(this as ChatSession, _$identity);

  /// Serializes this ChatSession to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatSession &&
            (identical(other.collabId, collabId) ||
                other.collabId == collabId) &&
            (identical(other.partnerName, partnerName) ||
                other.partnerName == partnerName) &&
            (identical(other.collabStatus, collabStatus) ||
                other.collabStatus == collabStatus) &&
            (identical(other.collabWhere, collabWhere) ||
                other.collabWhere == collabWhere) &&
            (identical(other.collabWhen, collabWhen) ||
                other.collabWhen == collabWhen) &&
            (identical(other.partnerPhotoUrl, partnerPhotoUrl) ||
                other.partnerPhotoUrl == partnerPhotoUrl) &&
            (identical(other.collabOrigin, collabOrigin) ||
                other.collabOrigin == collabOrigin) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      collabId,
      partnerName,
      collabStatus,
      collabWhere,
      collabWhen,
      partnerPhotoUrl,
      collabOrigin,
      expiresAt);

  @override
  String toString() {
    return 'ChatSession(collabId: $collabId, partnerName: $partnerName, collabStatus: $collabStatus, collabWhere: $collabWhere, collabWhen: $collabWhen, partnerPhotoUrl: $partnerPhotoUrl, collabOrigin: $collabOrigin, expiresAt: $expiresAt)';
  }
}

/// @nodoc
abstract mixin class $ChatSessionCopyWith<$Res> {
  factory $ChatSessionCopyWith(
          ChatSession value, $Res Function(ChatSession) _then) =
      _$ChatSessionCopyWithImpl;
  @useResult
  $Res call(
      {String collabId,
      String partnerName,
      String collabStatus,
      String collabWhere,
      String collabWhen,
      String? partnerPhotoUrl,
      String? collabOrigin,
      DateTime? expiresAt});
}

/// @nodoc
class _$ChatSessionCopyWithImpl<$Res> implements $ChatSessionCopyWith<$Res> {
  _$ChatSessionCopyWithImpl(this._self, this._then);

  final ChatSession _self;
  final $Res Function(ChatSession) _then;

  /// Create a copy of ChatSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? collabId = null,
    Object? partnerName = null,
    Object? collabStatus = null,
    Object? collabWhere = null,
    Object? collabWhen = null,
    Object? partnerPhotoUrl = freezed,
    Object? collabOrigin = freezed,
    Object? expiresAt = freezed,
  }) {
    return _then(_self.copyWith(
      collabId: null == collabId
          ? _self.collabId
          : collabId // ignore: cast_nullable_to_non_nullable
              as String,
      partnerName: null == partnerName
          ? _self.partnerName
          : partnerName // ignore: cast_nullable_to_non_nullable
              as String,
      collabStatus: null == collabStatus
          ? _self.collabStatus
          : collabStatus // ignore: cast_nullable_to_non_nullable
              as String,
      collabWhere: null == collabWhere
          ? _self.collabWhere
          : collabWhere // ignore: cast_nullable_to_non_nullable
              as String,
      collabWhen: null == collabWhen
          ? _self.collabWhen
          : collabWhen // ignore: cast_nullable_to_non_nullable
              as String,
      partnerPhotoUrl: freezed == partnerPhotoUrl
          ? _self.partnerPhotoUrl
          : partnerPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      collabOrigin: freezed == collabOrigin
          ? _self.collabOrigin
          : collabOrigin // ignore: cast_nullable_to_non_nullable
              as String?,
      expiresAt: freezed == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ChatSession].
extension ChatSessionPatterns on ChatSession {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ChatSession value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChatSession() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_ChatSession value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatSession():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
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
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ChatSession value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatSession() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String collabId,
            String partnerName,
            String collabStatus,
            String collabWhere,
            String collabWhen,
            String? partnerPhotoUrl,
            String? collabOrigin,
            DateTime? expiresAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChatSession() when $default != null:
        return $default(
            _that.collabId,
            _that.partnerName,
            _that.collabStatus,
            _that.collabWhere,
            _that.collabWhen,
            _that.partnerPhotoUrl,
            _that.collabOrigin,
            _that.expiresAt);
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
  TResult when<TResult extends Object?>(
    TResult Function(
            String collabId,
            String partnerName,
            String collabStatus,
            String collabWhere,
            String collabWhen,
            String? partnerPhotoUrl,
            String? collabOrigin,
            DateTime? expiresAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatSession():
        return $default(
            _that.collabId,
            _that.partnerName,
            _that.collabStatus,
            _that.collabWhere,
            _that.collabWhen,
            _that.partnerPhotoUrl,
            _that.collabOrigin,
            _that.expiresAt);
      case _:
        throw StateError('Unexpected subclass');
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
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String collabId,
            String partnerName,
            String collabStatus,
            String collabWhere,
            String collabWhen,
            String? partnerPhotoUrl,
            String? collabOrigin,
            DateTime? expiresAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatSession() when $default != null:
        return $default(
            _that.collabId,
            _that.partnerName,
            _that.collabStatus,
            _that.collabWhere,
            _that.collabWhen,
            _that.partnerPhotoUrl,
            _that.collabOrigin,
            _that.expiresAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ChatSession implements ChatSession {
  const _ChatSession(
      {required this.collabId,
      required this.partnerName,
      required this.collabStatus,
      required this.collabWhere,
      required this.collabWhen,
      this.partnerPhotoUrl,
      this.collabOrigin,
      this.expiresAt});
  factory _ChatSession.fromJson(Map<String, dynamic> json) =>
      _$ChatSessionFromJson(json);

  @override
  final String collabId;
  @override
  final String partnerName;
  @override
  final String collabStatus;
  @override
  final String collabWhere;
  @override
  final String collabWhen;
  @override
  final String? partnerPhotoUrl;
  @override
  final String? collabOrigin;
  @override
  final DateTime? expiresAt;

  /// Create a copy of ChatSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChatSessionCopyWith<_ChatSession> get copyWith =>
      __$ChatSessionCopyWithImpl<_ChatSession>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ChatSessionToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChatSession &&
            (identical(other.collabId, collabId) ||
                other.collabId == collabId) &&
            (identical(other.partnerName, partnerName) ||
                other.partnerName == partnerName) &&
            (identical(other.collabStatus, collabStatus) ||
                other.collabStatus == collabStatus) &&
            (identical(other.collabWhere, collabWhere) ||
                other.collabWhere == collabWhere) &&
            (identical(other.collabWhen, collabWhen) ||
                other.collabWhen == collabWhen) &&
            (identical(other.partnerPhotoUrl, partnerPhotoUrl) ||
                other.partnerPhotoUrl == partnerPhotoUrl) &&
            (identical(other.collabOrigin, collabOrigin) ||
                other.collabOrigin == collabOrigin) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      collabId,
      partnerName,
      collabStatus,
      collabWhere,
      collabWhen,
      partnerPhotoUrl,
      collabOrigin,
      expiresAt);

  @override
  String toString() {
    return 'ChatSession(collabId: $collabId, partnerName: $partnerName, collabStatus: $collabStatus, collabWhere: $collabWhere, collabWhen: $collabWhen, partnerPhotoUrl: $partnerPhotoUrl, collabOrigin: $collabOrigin, expiresAt: $expiresAt)';
  }
}

/// @nodoc
abstract mixin class _$ChatSessionCopyWith<$Res>
    implements $ChatSessionCopyWith<$Res> {
  factory _$ChatSessionCopyWith(
          _ChatSession value, $Res Function(_ChatSession) _then) =
      __$ChatSessionCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String collabId,
      String partnerName,
      String collabStatus,
      String collabWhere,
      String collabWhen,
      String? partnerPhotoUrl,
      String? collabOrigin,
      DateTime? expiresAt});
}

/// @nodoc
class __$ChatSessionCopyWithImpl<$Res> implements _$ChatSessionCopyWith<$Res> {
  __$ChatSessionCopyWithImpl(this._self, this._then);

  final _ChatSession _self;
  final $Res Function(_ChatSession) _then;

  /// Create a copy of ChatSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? collabId = null,
    Object? partnerName = null,
    Object? collabStatus = null,
    Object? collabWhere = null,
    Object? collabWhen = null,
    Object? partnerPhotoUrl = freezed,
    Object? collabOrigin = freezed,
    Object? expiresAt = freezed,
  }) {
    return _then(_ChatSession(
      collabId: null == collabId
          ? _self.collabId
          : collabId // ignore: cast_nullable_to_non_nullable
              as String,
      partnerName: null == partnerName
          ? _self.partnerName
          : partnerName // ignore: cast_nullable_to_non_nullable
              as String,
      collabStatus: null == collabStatus
          ? _self.collabStatus
          : collabStatus // ignore: cast_nullable_to_non_nullable
              as String,
      collabWhere: null == collabWhere
          ? _self.collabWhere
          : collabWhere // ignore: cast_nullable_to_non_nullable
              as String,
      collabWhen: null == collabWhen
          ? _self.collabWhen
          : collabWhen // ignore: cast_nullable_to_non_nullable
              as String,
      partnerPhotoUrl: freezed == partnerPhotoUrl
          ? _self.partnerPhotoUrl
          : partnerPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      collabOrigin: freezed == collabOrigin
          ? _self.collabOrigin
          : collabOrigin // ignore: cast_nullable_to_non_nullable
              as String?,
      expiresAt: freezed == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
