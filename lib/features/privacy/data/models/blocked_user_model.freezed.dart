// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'blocked_user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BlockedUserModel {
  String get blockedUserId;
  DateTime get blockedAt;
  String? get blockedUserName;
  String? get blockedUserPhotoUrl;

  /// Create a copy of BlockedUserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BlockedUserModelCopyWith<BlockedUserModel> get copyWith =>
      _$BlockedUserModelCopyWithImpl<BlockedUserModel>(
          this as BlockedUserModel, _$identity);

  /// Serializes this BlockedUserModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BlockedUserModel &&
            (identical(other.blockedUserId, blockedUserId) ||
                other.blockedUserId == blockedUserId) &&
            (identical(other.blockedAt, blockedAt) ||
                other.blockedAt == blockedAt) &&
            (identical(other.blockedUserName, blockedUserName) ||
                other.blockedUserName == blockedUserName) &&
            (identical(other.blockedUserPhotoUrl, blockedUserPhotoUrl) ||
                other.blockedUserPhotoUrl == blockedUserPhotoUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, blockedUserId, blockedAt,
      blockedUserName, blockedUserPhotoUrl);

  @override
  String toString() {
    return 'BlockedUserModel(blockedUserId: $blockedUserId, blockedAt: $blockedAt, blockedUserName: $blockedUserName, blockedUserPhotoUrl: $blockedUserPhotoUrl)';
  }
}

/// @nodoc
abstract mixin class $BlockedUserModelCopyWith<$Res> {
  factory $BlockedUserModelCopyWith(
          BlockedUserModel value, $Res Function(BlockedUserModel) _then) =
      _$BlockedUserModelCopyWithImpl;
  @useResult
  $Res call(
      {String blockedUserId,
      DateTime blockedAt,
      String? blockedUserName,
      String? blockedUserPhotoUrl});
}

/// @nodoc
class _$BlockedUserModelCopyWithImpl<$Res>
    implements $BlockedUserModelCopyWith<$Res> {
  _$BlockedUserModelCopyWithImpl(this._self, this._then);

  final BlockedUserModel _self;
  final $Res Function(BlockedUserModel) _then;

  /// Create a copy of BlockedUserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? blockedUserId = null,
    Object? blockedAt = null,
    Object? blockedUserName = freezed,
    Object? blockedUserPhotoUrl = freezed,
  }) {
    return _then(_self.copyWith(
      blockedUserId: null == blockedUserId
          ? _self.blockedUserId
          : blockedUserId // ignore: cast_nullable_to_non_nullable
              as String,
      blockedAt: null == blockedAt
          ? _self.blockedAt
          : blockedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      blockedUserName: freezed == blockedUserName
          ? _self.blockedUserName
          : blockedUserName // ignore: cast_nullable_to_non_nullable
              as String?,
      blockedUserPhotoUrl: freezed == blockedUserPhotoUrl
          ? _self.blockedUserPhotoUrl
          : blockedUserPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [BlockedUserModel].
extension BlockedUserModelPatterns on BlockedUserModel {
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
    TResult Function(_BlockedUserModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BlockedUserModel() when $default != null:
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
    TResult Function(_BlockedUserModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BlockedUserModel():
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
    TResult? Function(_BlockedUserModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BlockedUserModel() when $default != null:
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
    TResult Function(String blockedUserId, DateTime blockedAt,
            String? blockedUserName, String? blockedUserPhotoUrl)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BlockedUserModel() when $default != null:
        return $default(_that.blockedUserId, _that.blockedAt,
            _that.blockedUserName, _that.blockedUserPhotoUrl);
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
    TResult Function(String blockedUserId, DateTime blockedAt,
            String? blockedUserName, String? blockedUserPhotoUrl)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BlockedUserModel():
        return $default(_that.blockedUserId, _that.blockedAt,
            _that.blockedUserName, _that.blockedUserPhotoUrl);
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
    TResult? Function(String blockedUserId, DateTime blockedAt,
            String? blockedUserName, String? blockedUserPhotoUrl)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BlockedUserModel() when $default != null:
        return $default(_that.blockedUserId, _that.blockedAt,
            _that.blockedUserName, _that.blockedUserPhotoUrl);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _BlockedUserModel implements BlockedUserModel {
  const _BlockedUserModel(
      {required this.blockedUserId,
      required this.blockedAt,
      this.blockedUserName,
      this.blockedUserPhotoUrl});
  factory _BlockedUserModel.fromJson(Map<String, dynamic> json) =>
      _$BlockedUserModelFromJson(json);

  @override
  final String blockedUserId;
  @override
  final DateTime blockedAt;
  @override
  final String? blockedUserName;
  @override
  final String? blockedUserPhotoUrl;

  /// Create a copy of BlockedUserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BlockedUserModelCopyWith<_BlockedUserModel> get copyWith =>
      __$BlockedUserModelCopyWithImpl<_BlockedUserModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$BlockedUserModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BlockedUserModel &&
            (identical(other.blockedUserId, blockedUserId) ||
                other.blockedUserId == blockedUserId) &&
            (identical(other.blockedAt, blockedAt) ||
                other.blockedAt == blockedAt) &&
            (identical(other.blockedUserName, blockedUserName) ||
                other.blockedUserName == blockedUserName) &&
            (identical(other.blockedUserPhotoUrl, blockedUserPhotoUrl) ||
                other.blockedUserPhotoUrl == blockedUserPhotoUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, blockedUserId, blockedAt,
      blockedUserName, blockedUserPhotoUrl);

  @override
  String toString() {
    return 'BlockedUserModel(blockedUserId: $blockedUserId, blockedAt: $blockedAt, blockedUserName: $blockedUserName, blockedUserPhotoUrl: $blockedUserPhotoUrl)';
  }
}

/// @nodoc
abstract mixin class _$BlockedUserModelCopyWith<$Res>
    implements $BlockedUserModelCopyWith<$Res> {
  factory _$BlockedUserModelCopyWith(
          _BlockedUserModel value, $Res Function(_BlockedUserModel) _then) =
      __$BlockedUserModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String blockedUserId,
      DateTime blockedAt,
      String? blockedUserName,
      String? blockedUserPhotoUrl});
}

/// @nodoc
class __$BlockedUserModelCopyWithImpl<$Res>
    implements _$BlockedUserModelCopyWith<$Res> {
  __$BlockedUserModelCopyWithImpl(this._self, this._then);

  final _BlockedUserModel _self;
  final $Res Function(_BlockedUserModel) _then;

  /// Create a copy of BlockedUserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? blockedUserId = null,
    Object? blockedAt = null,
    Object? blockedUserName = freezed,
    Object? blockedUserPhotoUrl = freezed,
  }) {
    return _then(_BlockedUserModel(
      blockedUserId: null == blockedUserId
          ? _self.blockedUserId
          : blockedUserId // ignore: cast_nullable_to_non_nullable
              as String,
      blockedAt: null == blockedAt
          ? _self.blockedAt
          : blockedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      blockedUserName: freezed == blockedUserName
          ? _self.blockedUserName
          : blockedUserName // ignore: cast_nullable_to_non_nullable
              as String?,
      blockedUserPhotoUrl: freezed == blockedUserPhotoUrl
          ? _self.blockedUserPhotoUrl
          : blockedUserPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
