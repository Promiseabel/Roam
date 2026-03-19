// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserModel {
  String get uid;
  String get firstName;
  String get phoneNumber;
  DateTime get createdAt;
  DateTime get updatedAt;
  String? get photoUrl;
  String? get bannerUrl;
  String? get bio;
  List<String> get vibes;
  List<String> get privacyFilter;
  String? get fcmToken;
  bool get isOnboarded;
  String? get activeCheckInId;
  DateTime? get deletedAt;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<UserModel> get copyWith =>
      _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserModel &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl) &&
            (identical(other.bannerUrl, bannerUrl) ||
                other.bannerUrl == bannerUrl) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            const DeepCollectionEquality().equals(other.vibes, vibes) &&
            const DeepCollectionEquality()
                .equals(other.privacyFilter, privacyFilter) &&
            (identical(other.fcmToken, fcmToken) ||
                other.fcmToken == fcmToken) &&
            (identical(other.isOnboarded, isOnboarded) ||
                other.isOnboarded == isOnboarded) &&
            (identical(other.activeCheckInId, activeCheckInId) ||
                other.activeCheckInId == activeCheckInId) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      uid,
      firstName,
      phoneNumber,
      createdAt,
      updatedAt,
      photoUrl,
      bannerUrl,
      bio,
      const DeepCollectionEquality().hash(vibes),
      const DeepCollectionEquality().hash(privacyFilter),
      fcmToken,
      isOnboarded,
      activeCheckInId,
      deletedAt);

  @override
  String toString() {
    return 'UserModel(uid: $uid, firstName: $firstName, phoneNumber: $phoneNumber, createdAt: $createdAt, updatedAt: $updatedAt, photoUrl: $photoUrl, bannerUrl: $bannerUrl, bio: $bio, vibes: $vibes, privacyFilter: $privacyFilter, fcmToken: $fcmToken, isOnboarded: $isOnboarded, activeCheckInId: $activeCheckInId, deletedAt: $deletedAt)';
  }
}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) =
      _$UserModelCopyWithImpl;
  @useResult
  $Res call(
      {String uid,
      String firstName,
      String phoneNumber,
      DateTime createdAt,
      DateTime updatedAt,
      String? photoUrl,
      String? bannerUrl,
      String? bio,
      List<String> vibes,
      List<String> privacyFilter,
      String? fcmToken,
      bool isOnboarded,
      String? activeCheckInId,
      DateTime? deletedAt});
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res> implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = null,
    Object? firstName = null,
    Object? phoneNumber = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? photoUrl = freezed,
    Object? bannerUrl = freezed,
    Object? bio = freezed,
    Object? vibes = null,
    Object? privacyFilter = null,
    Object? fcmToken = freezed,
    Object? isOnboarded = null,
    Object? activeCheckInId = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(_self.copyWith(
      uid: null == uid
          ? _self.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _self.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _self.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      photoUrl: freezed == photoUrl
          ? _self.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      bannerUrl: freezed == bannerUrl
          ? _self.bannerUrl
          : bannerUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _self.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      vibes: null == vibes
          ? _self.vibes
          : vibes // ignore: cast_nullable_to_non_nullable
              as List<String>,
      privacyFilter: null == privacyFilter
          ? _self.privacyFilter
          : privacyFilter // ignore: cast_nullable_to_non_nullable
              as List<String>,
      fcmToken: freezed == fcmToken
          ? _self.fcmToken
          : fcmToken // ignore: cast_nullable_to_non_nullable
              as String?,
      isOnboarded: null == isOnboarded
          ? _self.isOnboarded
          : isOnboarded // ignore: cast_nullable_to_non_nullable
              as bool,
      activeCheckInId: freezed == activeCheckInId
          ? _self.activeCheckInId
          : activeCheckInId // ignore: cast_nullable_to_non_nullable
              as String?,
      deletedAt: freezed == deletedAt
          ? _self.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [UserModel].
extension UserModelPatterns on UserModel {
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
    TResult Function(_UserModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserModel() when $default != null:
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
    TResult Function(_UserModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserModel():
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
    TResult? Function(_UserModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserModel() when $default != null:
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
            String uid,
            String firstName,
            String phoneNumber,
            DateTime createdAt,
            DateTime updatedAt,
            String? photoUrl,
            String? bannerUrl,
            String? bio,
            List<String> vibes,
            List<String> privacyFilter,
            String? fcmToken,
            bool isOnboarded,
            String? activeCheckInId,
            DateTime? deletedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserModel() when $default != null:
        return $default(
            _that.uid,
            _that.firstName,
            _that.phoneNumber,
            _that.createdAt,
            _that.updatedAt,
            _that.photoUrl,
            _that.bannerUrl,
            _that.bio,
            _that.vibes,
            _that.privacyFilter,
            _that.fcmToken,
            _that.isOnboarded,
            _that.activeCheckInId,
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
            String uid,
            String firstName,
            String phoneNumber,
            DateTime createdAt,
            DateTime updatedAt,
            String? photoUrl,
            String? bannerUrl,
            String? bio,
            List<String> vibes,
            List<String> privacyFilter,
            String? fcmToken,
            bool isOnboarded,
            String? activeCheckInId,
            DateTime? deletedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserModel():
        return $default(
            _that.uid,
            _that.firstName,
            _that.phoneNumber,
            _that.createdAt,
            _that.updatedAt,
            _that.photoUrl,
            _that.bannerUrl,
            _that.bio,
            _that.vibes,
            _that.privacyFilter,
            _that.fcmToken,
            _that.isOnboarded,
            _that.activeCheckInId,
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
            String uid,
            String firstName,
            String phoneNumber,
            DateTime createdAt,
            DateTime updatedAt,
            String? photoUrl,
            String? bannerUrl,
            String? bio,
            List<String> vibes,
            List<String> privacyFilter,
            String? fcmToken,
            bool isOnboarded,
            String? activeCheckInId,
            DateTime? deletedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserModel() when $default != null:
        return $default(
            _that.uid,
            _that.firstName,
            _that.phoneNumber,
            _that.createdAt,
            _that.updatedAt,
            _that.photoUrl,
            _that.bannerUrl,
            _that.bio,
            _that.vibes,
            _that.privacyFilter,
            _that.fcmToken,
            _that.isOnboarded,
            _that.activeCheckInId,
            _that.deletedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UserModel implements UserModel {
  const _UserModel(
      {required this.uid,
      required this.firstName,
      required this.phoneNumber,
      required this.createdAt,
      required this.updatedAt,
      this.photoUrl,
      this.bannerUrl,
      this.bio,
      final List<String> vibes = const [],
      final List<String> privacyFilter = const [],
      this.fcmToken,
      this.isOnboarded = false,
      this.activeCheckInId,
      this.deletedAt})
      : _vibes = vibes,
        _privacyFilter = privacyFilter;
  factory _UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  @override
  final String uid;
  @override
  final String firstName;
  @override
  final String phoneNumber;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final String? photoUrl;
  @override
  final String? bannerUrl;
  @override
  final String? bio;
  final List<String> _vibes;
  @override
  @JsonKey()
  List<String> get vibes {
    if (_vibes is EqualUnmodifiableListView) return _vibes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_vibes);
  }

  final List<String> _privacyFilter;
  @override
  @JsonKey()
  List<String> get privacyFilter {
    if (_privacyFilter is EqualUnmodifiableListView) return _privacyFilter;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_privacyFilter);
  }

  @override
  final String? fcmToken;
  @override
  @JsonKey()
  final bool isOnboarded;
  @override
  final String? activeCheckInId;
  @override
  final DateTime? deletedAt;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserModelCopyWith<_UserModel> get copyWith =>
      __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserModel &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl) &&
            (identical(other.bannerUrl, bannerUrl) ||
                other.bannerUrl == bannerUrl) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            const DeepCollectionEquality().equals(other._vibes, _vibes) &&
            const DeepCollectionEquality()
                .equals(other._privacyFilter, _privacyFilter) &&
            (identical(other.fcmToken, fcmToken) ||
                other.fcmToken == fcmToken) &&
            (identical(other.isOnboarded, isOnboarded) ||
                other.isOnboarded == isOnboarded) &&
            (identical(other.activeCheckInId, activeCheckInId) ||
                other.activeCheckInId == activeCheckInId) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      uid,
      firstName,
      phoneNumber,
      createdAt,
      updatedAt,
      photoUrl,
      bannerUrl,
      bio,
      const DeepCollectionEquality().hash(_vibes),
      const DeepCollectionEquality().hash(_privacyFilter),
      fcmToken,
      isOnboarded,
      activeCheckInId,
      deletedAt);

  @override
  String toString() {
    return 'UserModel(uid: $uid, firstName: $firstName, phoneNumber: $phoneNumber, createdAt: $createdAt, updatedAt: $updatedAt, photoUrl: $photoUrl, bannerUrl: $bannerUrl, bio: $bio, vibes: $vibes, privacyFilter: $privacyFilter, fcmToken: $fcmToken, isOnboarded: $isOnboarded, activeCheckInId: $activeCheckInId, deletedAt: $deletedAt)';
  }
}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(
          _UserModel value, $Res Function(_UserModel) _then) =
      __$UserModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String uid,
      String firstName,
      String phoneNumber,
      DateTime createdAt,
      DateTime updatedAt,
      String? photoUrl,
      String? bannerUrl,
      String? bio,
      List<String> vibes,
      List<String> privacyFilter,
      String? fcmToken,
      bool isOnboarded,
      String? activeCheckInId,
      DateTime? deletedAt});
}

/// @nodoc
class __$UserModelCopyWithImpl<$Res> implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? uid = null,
    Object? firstName = null,
    Object? phoneNumber = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? photoUrl = freezed,
    Object? bannerUrl = freezed,
    Object? bio = freezed,
    Object? vibes = null,
    Object? privacyFilter = null,
    Object? fcmToken = freezed,
    Object? isOnboarded = null,
    Object? activeCheckInId = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(_UserModel(
      uid: null == uid
          ? _self.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _self.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _self.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      photoUrl: freezed == photoUrl
          ? _self.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      bannerUrl: freezed == bannerUrl
          ? _self.bannerUrl
          : bannerUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _self.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      vibes: null == vibes
          ? _self._vibes
          : vibes // ignore: cast_nullable_to_non_nullable
              as List<String>,
      privacyFilter: null == privacyFilter
          ? _self._privacyFilter
          : privacyFilter // ignore: cast_nullable_to_non_nullable
              as List<String>,
      fcmToken: freezed == fcmToken
          ? _self.fcmToken
          : fcmToken // ignore: cast_nullable_to_non_nullable
              as String?,
      isOnboarded: null == isOnboarded
          ? _self.isOnboarded
          : isOnboarded // ignore: cast_nullable_to_non_nullable
              as bool,
      activeCheckInId: freezed == activeCheckInId
          ? _self.activeCheckInId
          : activeCheckInId // ignore: cast_nullable_to_non_nullable
              as String?,
      deletedAt: freezed == deletedAt
          ? _self.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
