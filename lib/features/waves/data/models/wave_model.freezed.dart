// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wave_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WaveModel {
  String get id;
  String get fromUserId;
  String get toUserId;
  String get venueId;
  String get status;
  String get fromUserName;
  String get toUserName;
  String get venueName;
  DateTime get createdAt;
  DateTime get expiresAt;
  String? get fromUserPhotoUrl;
  String? get toUserPhotoUrl;
  DateTime? get mutualAt;
  DateTime? get deletedAt;

  /// Create a copy of WaveModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WaveModelCopyWith<WaveModel> get copyWith =>
      _$WaveModelCopyWithImpl<WaveModel>(this as WaveModel, _$identity);

  /// Serializes this WaveModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WaveModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fromUserId, fromUserId) ||
                other.fromUserId == fromUserId) &&
            (identical(other.toUserId, toUserId) ||
                other.toUserId == toUserId) &&
            (identical(other.venueId, venueId) || other.venueId == venueId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.fromUserName, fromUserName) ||
                other.fromUserName == fromUserName) &&
            (identical(other.toUserName, toUserName) ||
                other.toUserName == toUserName) &&
            (identical(other.venueName, venueName) ||
                other.venueName == venueName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.fromUserPhotoUrl, fromUserPhotoUrl) ||
                other.fromUserPhotoUrl == fromUserPhotoUrl) &&
            (identical(other.toUserPhotoUrl, toUserPhotoUrl) ||
                other.toUserPhotoUrl == toUserPhotoUrl) &&
            (identical(other.mutualAt, mutualAt) ||
                other.mutualAt == mutualAt) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      fromUserId,
      toUserId,
      venueId,
      status,
      fromUserName,
      toUserName,
      venueName,
      createdAt,
      expiresAt,
      fromUserPhotoUrl,
      toUserPhotoUrl,
      mutualAt,
      deletedAt);

  @override
  String toString() {
    return 'WaveModel(id: $id, fromUserId: $fromUserId, toUserId: $toUserId, venueId: $venueId, status: $status, fromUserName: $fromUserName, toUserName: $toUserName, venueName: $venueName, createdAt: $createdAt, expiresAt: $expiresAt, fromUserPhotoUrl: $fromUserPhotoUrl, toUserPhotoUrl: $toUserPhotoUrl, mutualAt: $mutualAt, deletedAt: $deletedAt)';
  }
}

/// @nodoc
abstract mixin class $WaveModelCopyWith<$Res> {
  factory $WaveModelCopyWith(WaveModel value, $Res Function(WaveModel) _then) =
      _$WaveModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String fromUserId,
      String toUserId,
      String venueId,
      String status,
      String fromUserName,
      String toUserName,
      String venueName,
      DateTime createdAt,
      DateTime expiresAt,
      String? fromUserPhotoUrl,
      String? toUserPhotoUrl,
      DateTime? mutualAt,
      DateTime? deletedAt});
}

/// @nodoc
class _$WaveModelCopyWithImpl<$Res> implements $WaveModelCopyWith<$Res> {
  _$WaveModelCopyWithImpl(this._self, this._then);

  final WaveModel _self;
  final $Res Function(WaveModel) _then;

  /// Create a copy of WaveModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fromUserId = null,
    Object? toUserId = null,
    Object? venueId = null,
    Object? status = null,
    Object? fromUserName = null,
    Object? toUserName = null,
    Object? venueName = null,
    Object? createdAt = null,
    Object? expiresAt = null,
    Object? fromUserPhotoUrl = freezed,
    Object? toUserPhotoUrl = freezed,
    Object? mutualAt = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      fromUserId: null == fromUserId
          ? _self.fromUserId
          : fromUserId // ignore: cast_nullable_to_non_nullable
              as String,
      toUserId: null == toUserId
          ? _self.toUserId
          : toUserId // ignore: cast_nullable_to_non_nullable
              as String,
      venueId: null == venueId
          ? _self.venueId
          : venueId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      fromUserName: null == fromUserName
          ? _self.fromUserName
          : fromUserName // ignore: cast_nullable_to_non_nullable
              as String,
      toUserName: null == toUserName
          ? _self.toUserName
          : toUserName // ignore: cast_nullable_to_non_nullable
              as String,
      venueName: null == venueName
          ? _self.venueName
          : venueName // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      expiresAt: null == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      fromUserPhotoUrl: freezed == fromUserPhotoUrl
          ? _self.fromUserPhotoUrl
          : fromUserPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      toUserPhotoUrl: freezed == toUserPhotoUrl
          ? _self.toUserPhotoUrl
          : toUserPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      mutualAt: freezed == mutualAt
          ? _self.mutualAt
          : mutualAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deletedAt: freezed == deletedAt
          ? _self.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [WaveModel].
extension WaveModelPatterns on WaveModel {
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
    TResult Function(_WaveModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WaveModel() when $default != null:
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
    TResult Function(_WaveModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WaveModel():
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
    TResult? Function(_WaveModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WaveModel() when $default != null:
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
            String fromUserId,
            String toUserId,
            String venueId,
            String status,
            String fromUserName,
            String toUserName,
            String venueName,
            DateTime createdAt,
            DateTime expiresAt,
            String? fromUserPhotoUrl,
            String? toUserPhotoUrl,
            DateTime? mutualAt,
            DateTime? deletedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WaveModel() when $default != null:
        return $default(
            _that.id,
            _that.fromUserId,
            _that.toUserId,
            _that.venueId,
            _that.status,
            _that.fromUserName,
            _that.toUserName,
            _that.venueName,
            _that.createdAt,
            _that.expiresAt,
            _that.fromUserPhotoUrl,
            _that.toUserPhotoUrl,
            _that.mutualAt,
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
            String fromUserId,
            String toUserId,
            String venueId,
            String status,
            String fromUserName,
            String toUserName,
            String venueName,
            DateTime createdAt,
            DateTime expiresAt,
            String? fromUserPhotoUrl,
            String? toUserPhotoUrl,
            DateTime? mutualAt,
            DateTime? deletedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WaveModel():
        return $default(
            _that.id,
            _that.fromUserId,
            _that.toUserId,
            _that.venueId,
            _that.status,
            _that.fromUserName,
            _that.toUserName,
            _that.venueName,
            _that.createdAt,
            _that.expiresAt,
            _that.fromUserPhotoUrl,
            _that.toUserPhotoUrl,
            _that.mutualAt,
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
            String fromUserId,
            String toUserId,
            String venueId,
            String status,
            String fromUserName,
            String toUserName,
            String venueName,
            DateTime createdAt,
            DateTime expiresAt,
            String? fromUserPhotoUrl,
            String? toUserPhotoUrl,
            DateTime? mutualAt,
            DateTime? deletedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WaveModel() when $default != null:
        return $default(
            _that.id,
            _that.fromUserId,
            _that.toUserId,
            _that.venueId,
            _that.status,
            _that.fromUserName,
            _that.toUserName,
            _that.venueName,
            _that.createdAt,
            _that.expiresAt,
            _that.fromUserPhotoUrl,
            _that.toUserPhotoUrl,
            _that.mutualAt,
            _that.deletedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _WaveModel implements WaveModel {
  const _WaveModel(
      {required this.id,
      required this.fromUserId,
      required this.toUserId,
      required this.venueId,
      required this.status,
      required this.fromUserName,
      required this.toUserName,
      required this.venueName,
      required this.createdAt,
      required this.expiresAt,
      this.fromUserPhotoUrl,
      this.toUserPhotoUrl,
      this.mutualAt,
      this.deletedAt});
  factory _WaveModel.fromJson(Map<String, dynamic> json) =>
      _$WaveModelFromJson(json);

  @override
  final String id;
  @override
  final String fromUserId;
  @override
  final String toUserId;
  @override
  final String venueId;
  @override
  final String status;
  @override
  final String fromUserName;
  @override
  final String toUserName;
  @override
  final String venueName;
  @override
  final DateTime createdAt;
  @override
  final DateTime expiresAt;
  @override
  final String? fromUserPhotoUrl;
  @override
  final String? toUserPhotoUrl;
  @override
  final DateTime? mutualAt;
  @override
  final DateTime? deletedAt;

  /// Create a copy of WaveModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WaveModelCopyWith<_WaveModel> get copyWith =>
      __$WaveModelCopyWithImpl<_WaveModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$WaveModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WaveModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fromUserId, fromUserId) ||
                other.fromUserId == fromUserId) &&
            (identical(other.toUserId, toUserId) ||
                other.toUserId == toUserId) &&
            (identical(other.venueId, venueId) || other.venueId == venueId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.fromUserName, fromUserName) ||
                other.fromUserName == fromUserName) &&
            (identical(other.toUserName, toUserName) ||
                other.toUserName == toUserName) &&
            (identical(other.venueName, venueName) ||
                other.venueName == venueName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.fromUserPhotoUrl, fromUserPhotoUrl) ||
                other.fromUserPhotoUrl == fromUserPhotoUrl) &&
            (identical(other.toUserPhotoUrl, toUserPhotoUrl) ||
                other.toUserPhotoUrl == toUserPhotoUrl) &&
            (identical(other.mutualAt, mutualAt) ||
                other.mutualAt == mutualAt) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      fromUserId,
      toUserId,
      venueId,
      status,
      fromUserName,
      toUserName,
      venueName,
      createdAt,
      expiresAt,
      fromUserPhotoUrl,
      toUserPhotoUrl,
      mutualAt,
      deletedAt);

  @override
  String toString() {
    return 'WaveModel(id: $id, fromUserId: $fromUserId, toUserId: $toUserId, venueId: $venueId, status: $status, fromUserName: $fromUserName, toUserName: $toUserName, venueName: $venueName, createdAt: $createdAt, expiresAt: $expiresAt, fromUserPhotoUrl: $fromUserPhotoUrl, toUserPhotoUrl: $toUserPhotoUrl, mutualAt: $mutualAt, deletedAt: $deletedAt)';
  }
}

/// @nodoc
abstract mixin class _$WaveModelCopyWith<$Res>
    implements $WaveModelCopyWith<$Res> {
  factory _$WaveModelCopyWith(
          _WaveModel value, $Res Function(_WaveModel) _then) =
      __$WaveModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String fromUserId,
      String toUserId,
      String venueId,
      String status,
      String fromUserName,
      String toUserName,
      String venueName,
      DateTime createdAt,
      DateTime expiresAt,
      String? fromUserPhotoUrl,
      String? toUserPhotoUrl,
      DateTime? mutualAt,
      DateTime? deletedAt});
}

/// @nodoc
class __$WaveModelCopyWithImpl<$Res> implements _$WaveModelCopyWith<$Res> {
  __$WaveModelCopyWithImpl(this._self, this._then);

  final _WaveModel _self;
  final $Res Function(_WaveModel) _then;

  /// Create a copy of WaveModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? fromUserId = null,
    Object? toUserId = null,
    Object? venueId = null,
    Object? status = null,
    Object? fromUserName = null,
    Object? toUserName = null,
    Object? venueName = null,
    Object? createdAt = null,
    Object? expiresAt = null,
    Object? fromUserPhotoUrl = freezed,
    Object? toUserPhotoUrl = freezed,
    Object? mutualAt = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(_WaveModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      fromUserId: null == fromUserId
          ? _self.fromUserId
          : fromUserId // ignore: cast_nullable_to_non_nullable
              as String,
      toUserId: null == toUserId
          ? _self.toUserId
          : toUserId // ignore: cast_nullable_to_non_nullable
              as String,
      venueId: null == venueId
          ? _self.venueId
          : venueId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      fromUserName: null == fromUserName
          ? _self.fromUserName
          : fromUserName // ignore: cast_nullable_to_non_nullable
              as String,
      toUserName: null == toUserName
          ? _self.toUserName
          : toUserName // ignore: cast_nullable_to_non_nullable
              as String,
      venueName: null == venueName
          ? _self.venueName
          : venueName // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      expiresAt: null == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      fromUserPhotoUrl: freezed == fromUserPhotoUrl
          ? _self.fromUserPhotoUrl
          : fromUserPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      toUserPhotoUrl: freezed == toUserPhotoUrl
          ? _self.toUserPhotoUrl
          : toUserPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      mutualAt: freezed == mutualAt
          ? _self.mutualAt
          : mutualAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deletedAt: freezed == deletedAt
          ? _self.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
