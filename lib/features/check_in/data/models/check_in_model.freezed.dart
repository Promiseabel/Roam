// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'check_in_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CheckInModel {
  String get id;
  String get userId;
  String get venueId;
  String get vibe;
  String get status;
  String get venueName;
  String get userName;
  DateTime get checkedInAt;
  DateTime get expiresAt;
  String? get eventId;
  String? get userPhotoUrl;
  DateTime? get checkedOutAt;
  DateTime? get deletedAt;

  /// Create a copy of CheckInModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CheckInModelCopyWith<CheckInModel> get copyWith =>
      _$CheckInModelCopyWithImpl<CheckInModel>(
          this as CheckInModel, _$identity);

  /// Serializes this CheckInModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CheckInModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.venueId, venueId) || other.venueId == venueId) &&
            (identical(other.vibe, vibe) || other.vibe == vibe) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.venueName, venueName) ||
                other.venueName == venueName) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.checkedInAt, checkedInAt) ||
                other.checkedInAt == checkedInAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.userPhotoUrl, userPhotoUrl) ||
                other.userPhotoUrl == userPhotoUrl) &&
            (identical(other.checkedOutAt, checkedOutAt) ||
                other.checkedOutAt == checkedOutAt) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      venueId,
      vibe,
      status,
      venueName,
      userName,
      checkedInAt,
      expiresAt,
      eventId,
      userPhotoUrl,
      checkedOutAt,
      deletedAt);

  @override
  String toString() {
    return 'CheckInModel(id: $id, userId: $userId, venueId: $venueId, vibe: $vibe, status: $status, venueName: $venueName, userName: $userName, checkedInAt: $checkedInAt, expiresAt: $expiresAt, eventId: $eventId, userPhotoUrl: $userPhotoUrl, checkedOutAt: $checkedOutAt, deletedAt: $deletedAt)';
  }
}

/// @nodoc
abstract mixin class $CheckInModelCopyWith<$Res> {
  factory $CheckInModelCopyWith(
          CheckInModel value, $Res Function(CheckInModel) _then) =
      _$CheckInModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String userId,
      String venueId,
      String vibe,
      String status,
      String venueName,
      String userName,
      DateTime checkedInAt,
      DateTime expiresAt,
      String? eventId,
      String? userPhotoUrl,
      DateTime? checkedOutAt,
      DateTime? deletedAt});
}

/// @nodoc
class _$CheckInModelCopyWithImpl<$Res> implements $CheckInModelCopyWith<$Res> {
  _$CheckInModelCopyWithImpl(this._self, this._then);

  final CheckInModel _self;
  final $Res Function(CheckInModel) _then;

  /// Create a copy of CheckInModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? venueId = null,
    Object? vibe = null,
    Object? status = null,
    Object? venueName = null,
    Object? userName = null,
    Object? checkedInAt = null,
    Object? expiresAt = null,
    Object? eventId = freezed,
    Object? userPhotoUrl = freezed,
    Object? checkedOutAt = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      venueId: null == venueId
          ? _self.venueId
          : venueId // ignore: cast_nullable_to_non_nullable
              as String,
      vibe: null == vibe
          ? _self.vibe
          : vibe // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      venueName: null == venueName
          ? _self.venueName
          : venueName // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      checkedInAt: null == checkedInAt
          ? _self.checkedInAt
          : checkedInAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      expiresAt: null == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      eventId: freezed == eventId
          ? _self.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String?,
      userPhotoUrl: freezed == userPhotoUrl
          ? _self.userPhotoUrl
          : userPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      checkedOutAt: freezed == checkedOutAt
          ? _self.checkedOutAt
          : checkedOutAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deletedAt: freezed == deletedAt
          ? _self.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CheckInModel].
extension CheckInModelPatterns on CheckInModel {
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
    TResult Function(_CheckInModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CheckInModel() when $default != null:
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
    TResult Function(_CheckInModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CheckInModel():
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
    TResult? Function(_CheckInModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CheckInModel() when $default != null:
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
            String id,
            String userId,
            String venueId,
            String vibe,
            String status,
            String venueName,
            String userName,
            DateTime checkedInAt,
            DateTime expiresAt,
            String? eventId,
            String? userPhotoUrl,
            DateTime? checkedOutAt,
            DateTime? deletedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CheckInModel() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.venueId,
            _that.vibe,
            _that.status,
            _that.venueName,
            _that.userName,
            _that.checkedInAt,
            _that.expiresAt,
            _that.eventId,
            _that.userPhotoUrl,
            _that.checkedOutAt,
            _that.deletedAt);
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
            String id,
            String userId,
            String venueId,
            String vibe,
            String status,
            String venueName,
            String userName,
            DateTime checkedInAt,
            DateTime expiresAt,
            String? eventId,
            String? userPhotoUrl,
            DateTime? checkedOutAt,
            DateTime? deletedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CheckInModel():
        return $default(
            _that.id,
            _that.userId,
            _that.venueId,
            _that.vibe,
            _that.status,
            _that.venueName,
            _that.userName,
            _that.checkedInAt,
            _that.expiresAt,
            _that.eventId,
            _that.userPhotoUrl,
            _that.checkedOutAt,
            _that.deletedAt);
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
            String id,
            String userId,
            String venueId,
            String vibe,
            String status,
            String venueName,
            String userName,
            DateTime checkedInAt,
            DateTime expiresAt,
            String? eventId,
            String? userPhotoUrl,
            DateTime? checkedOutAt,
            DateTime? deletedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CheckInModel() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.venueId,
            _that.vibe,
            _that.status,
            _that.venueName,
            _that.userName,
            _that.checkedInAt,
            _that.expiresAt,
            _that.eventId,
            _that.userPhotoUrl,
            _that.checkedOutAt,
            _that.deletedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CheckInModel implements CheckInModel {
  const _CheckInModel(
      {required this.id,
      required this.userId,
      required this.venueId,
      required this.vibe,
      required this.status,
      required this.venueName,
      required this.userName,
      required this.checkedInAt,
      required this.expiresAt,
      this.eventId,
      this.userPhotoUrl,
      this.checkedOutAt,
      this.deletedAt});
  factory _CheckInModel.fromJson(Map<String, dynamic> json) =>
      _$CheckInModelFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String venueId;
  @override
  final String vibe;
  @override
  final String status;
  @override
  final String venueName;
  @override
  final String userName;
  @override
  final DateTime checkedInAt;
  @override
  final DateTime expiresAt;
  @override
  final String? eventId;
  @override
  final String? userPhotoUrl;
  @override
  final DateTime? checkedOutAt;
  @override
  final DateTime? deletedAt;

  /// Create a copy of CheckInModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CheckInModelCopyWith<_CheckInModel> get copyWith =>
      __$CheckInModelCopyWithImpl<_CheckInModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CheckInModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CheckInModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.venueId, venueId) || other.venueId == venueId) &&
            (identical(other.vibe, vibe) || other.vibe == vibe) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.venueName, venueName) ||
                other.venueName == venueName) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.checkedInAt, checkedInAt) ||
                other.checkedInAt == checkedInAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.userPhotoUrl, userPhotoUrl) ||
                other.userPhotoUrl == userPhotoUrl) &&
            (identical(other.checkedOutAt, checkedOutAt) ||
                other.checkedOutAt == checkedOutAt) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      venueId,
      vibe,
      status,
      venueName,
      userName,
      checkedInAt,
      expiresAt,
      eventId,
      userPhotoUrl,
      checkedOutAt,
      deletedAt);

  @override
  String toString() {
    return 'CheckInModel(id: $id, userId: $userId, venueId: $venueId, vibe: $vibe, status: $status, venueName: $venueName, userName: $userName, checkedInAt: $checkedInAt, expiresAt: $expiresAt, eventId: $eventId, userPhotoUrl: $userPhotoUrl, checkedOutAt: $checkedOutAt, deletedAt: $deletedAt)';
  }
}

/// @nodoc
abstract mixin class _$CheckInModelCopyWith<$Res>
    implements $CheckInModelCopyWith<$Res> {
  factory _$CheckInModelCopyWith(
          _CheckInModel value, $Res Function(_CheckInModel) _then) =
      __$CheckInModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String venueId,
      String vibe,
      String status,
      String venueName,
      String userName,
      DateTime checkedInAt,
      DateTime expiresAt,
      String? eventId,
      String? userPhotoUrl,
      DateTime? checkedOutAt,
      DateTime? deletedAt});
}

/// @nodoc
class __$CheckInModelCopyWithImpl<$Res>
    implements _$CheckInModelCopyWith<$Res> {
  __$CheckInModelCopyWithImpl(this._self, this._then);

  final _CheckInModel _self;
  final $Res Function(_CheckInModel) _then;

  /// Create a copy of CheckInModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? venueId = null,
    Object? vibe = null,
    Object? status = null,
    Object? venueName = null,
    Object? userName = null,
    Object? checkedInAt = null,
    Object? expiresAt = null,
    Object? eventId = freezed,
    Object? userPhotoUrl = freezed,
    Object? checkedOutAt = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(_CheckInModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      venueId: null == venueId
          ? _self.venueId
          : venueId // ignore: cast_nullable_to_non_nullable
              as String,
      vibe: null == vibe
          ? _self.vibe
          : vibe // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      venueName: null == venueName
          ? _self.venueName
          : venueName // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _self.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      checkedInAt: null == checkedInAt
          ? _self.checkedInAt
          : checkedInAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      expiresAt: null == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      eventId: freezed == eventId
          ? _self.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String?,
      userPhotoUrl: freezed == userPhotoUrl
          ? _self.userPhotoUrl
          : userPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      checkedOutAt: freezed == checkedOutAt
          ? _self.checkedOutAt
          : checkedOutAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deletedAt: freezed == deletedAt
          ? _self.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
