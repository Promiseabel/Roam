// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EventModel {
  String get id;
  String get creatorId;
  String get name;
  String get vibe;
  double get radius;
  String get visibility;
  String get status;
  int get attendeeCount;
  List<String> get attendeeIds;
  String get creatorName;
  DateTime get startsAt;
  DateTime get expiresAt;
  DateTime get createdAt;
  String? get venueId;
  String? get description;
  String? get creatorPhotoUrl;
  String? get venueName;
  @GeoPointConverter()
  GeoPoint? get venueLocation;
  DateTime? get deletedAt;

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EventModelCopyWith<EventModel> get copyWith =>
      _$EventModelCopyWithImpl<EventModel>(this as EventModel, _$identity);

  /// Serializes this EventModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EventModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.creatorId, creatorId) ||
                other.creatorId == creatorId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.vibe, vibe) || other.vibe == vibe) &&
            (identical(other.radius, radius) || other.radius == radius) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.attendeeCount, attendeeCount) ||
                other.attendeeCount == attendeeCount) &&
            const DeepCollectionEquality()
                .equals(other.attendeeIds, attendeeIds) &&
            (identical(other.creatorName, creatorName) ||
                other.creatorName == creatorName) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.venueId, venueId) || other.venueId == venueId) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.creatorPhotoUrl, creatorPhotoUrl) ||
                other.creatorPhotoUrl == creatorPhotoUrl) &&
            (identical(other.venueName, venueName) ||
                other.venueName == venueName) &&
            (identical(other.venueLocation, venueLocation) ||
                other.venueLocation == venueLocation) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        creatorId,
        name,
        vibe,
        radius,
        visibility,
        status,
        attendeeCount,
        const DeepCollectionEquality().hash(attendeeIds),
        creatorName,
        startsAt,
        expiresAt,
        createdAt,
        venueId,
        description,
        creatorPhotoUrl,
        venueName,
        venueLocation,
        deletedAt
      ]);

  @override
  String toString() {
    return 'EventModel(id: $id, creatorId: $creatorId, name: $name, vibe: $vibe, radius: $radius, visibility: $visibility, status: $status, attendeeCount: $attendeeCount, attendeeIds: $attendeeIds, creatorName: $creatorName, startsAt: $startsAt, expiresAt: $expiresAt, createdAt: $createdAt, venueId: $venueId, description: $description, creatorPhotoUrl: $creatorPhotoUrl, venueName: $venueName, venueLocation: $venueLocation, deletedAt: $deletedAt)';
  }
}

/// @nodoc
abstract mixin class $EventModelCopyWith<$Res> {
  factory $EventModelCopyWith(
          EventModel value, $Res Function(EventModel) _then) =
      _$EventModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String creatorId,
      String name,
      String vibe,
      double radius,
      String visibility,
      String status,
      int attendeeCount,
      List<String> attendeeIds,
      String creatorName,
      DateTime startsAt,
      DateTime expiresAt,
      DateTime createdAt,
      String? venueId,
      String? description,
      String? creatorPhotoUrl,
      String? venueName,
      @GeoPointConverter() GeoPoint? venueLocation,
      DateTime? deletedAt});
}

/// @nodoc
class _$EventModelCopyWithImpl<$Res> implements $EventModelCopyWith<$Res> {
  _$EventModelCopyWithImpl(this._self, this._then);

  final EventModel _self;
  final $Res Function(EventModel) _then;

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? creatorId = null,
    Object? name = null,
    Object? vibe = null,
    Object? radius = null,
    Object? visibility = null,
    Object? status = null,
    Object? attendeeCount = null,
    Object? attendeeIds = null,
    Object? creatorName = null,
    Object? startsAt = null,
    Object? expiresAt = null,
    Object? createdAt = null,
    Object? venueId = freezed,
    Object? description = freezed,
    Object? creatorPhotoUrl = freezed,
    Object? venueName = freezed,
    Object? venueLocation = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      creatorId: null == creatorId
          ? _self.creatorId
          : creatorId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      vibe: null == vibe
          ? _self.vibe
          : vibe // ignore: cast_nullable_to_non_nullable
              as String,
      radius: null == radius
          ? _self.radius
          : radius // ignore: cast_nullable_to_non_nullable
              as double,
      visibility: null == visibility
          ? _self.visibility
          : visibility // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      attendeeCount: null == attendeeCount
          ? _self.attendeeCount
          : attendeeCount // ignore: cast_nullable_to_non_nullable
              as int,
      attendeeIds: null == attendeeIds
          ? _self.attendeeIds
          : attendeeIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      creatorName: null == creatorName
          ? _self.creatorName
          : creatorName // ignore: cast_nullable_to_non_nullable
              as String,
      startsAt: null == startsAt
          ? _self.startsAt
          : startsAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      expiresAt: null == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      venueId: freezed == venueId
          ? _self.venueId
          : venueId // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      creatorPhotoUrl: freezed == creatorPhotoUrl
          ? _self.creatorPhotoUrl
          : creatorPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      venueName: freezed == venueName
          ? _self.venueName
          : venueName // ignore: cast_nullable_to_non_nullable
              as String?,
      venueLocation: freezed == venueLocation
          ? _self.venueLocation
          : venueLocation // ignore: cast_nullable_to_non_nullable
              as GeoPoint?,
      deletedAt: freezed == deletedAt
          ? _self.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [EventModel].
extension EventModelPatterns on EventModel {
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
    TResult Function(_EventModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EventModel() when $default != null:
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
    TResult Function(_EventModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventModel():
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
    TResult? Function(_EventModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventModel() when $default != null:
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
            String creatorId,
            String name,
            String vibe,
            double radius,
            String visibility,
            String status,
            int attendeeCount,
            List<String> attendeeIds,
            String creatorName,
            DateTime startsAt,
            DateTime expiresAt,
            DateTime createdAt,
            String? venueId,
            String? description,
            String? creatorPhotoUrl,
            String? venueName,
            @GeoPointConverter() GeoPoint? venueLocation,
            DateTime? deletedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EventModel() when $default != null:
        return $default(
            _that.id,
            _that.creatorId,
            _that.name,
            _that.vibe,
            _that.radius,
            _that.visibility,
            _that.status,
            _that.attendeeCount,
            _that.attendeeIds,
            _that.creatorName,
            _that.startsAt,
            _that.expiresAt,
            _that.createdAt,
            _that.venueId,
            _that.description,
            _that.creatorPhotoUrl,
            _that.venueName,
            _that.venueLocation,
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
            String creatorId,
            String name,
            String vibe,
            double radius,
            String visibility,
            String status,
            int attendeeCount,
            List<String> attendeeIds,
            String creatorName,
            DateTime startsAt,
            DateTime expiresAt,
            DateTime createdAt,
            String? venueId,
            String? description,
            String? creatorPhotoUrl,
            String? venueName,
            @GeoPointConverter() GeoPoint? venueLocation,
            DateTime? deletedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventModel():
        return $default(
            _that.id,
            _that.creatorId,
            _that.name,
            _that.vibe,
            _that.radius,
            _that.visibility,
            _that.status,
            _that.attendeeCount,
            _that.attendeeIds,
            _that.creatorName,
            _that.startsAt,
            _that.expiresAt,
            _that.createdAt,
            _that.venueId,
            _that.description,
            _that.creatorPhotoUrl,
            _that.venueName,
            _that.venueLocation,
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
            String creatorId,
            String name,
            String vibe,
            double radius,
            String visibility,
            String status,
            int attendeeCount,
            List<String> attendeeIds,
            String creatorName,
            DateTime startsAt,
            DateTime expiresAt,
            DateTime createdAt,
            String? venueId,
            String? description,
            String? creatorPhotoUrl,
            String? venueName,
            @GeoPointConverter() GeoPoint? venueLocation,
            DateTime? deletedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EventModel() when $default != null:
        return $default(
            _that.id,
            _that.creatorId,
            _that.name,
            _that.vibe,
            _that.radius,
            _that.visibility,
            _that.status,
            _that.attendeeCount,
            _that.attendeeIds,
            _that.creatorName,
            _that.startsAt,
            _that.expiresAt,
            _that.createdAt,
            _that.venueId,
            _that.description,
            _that.creatorPhotoUrl,
            _that.venueName,
            _that.venueLocation,
            _that.deletedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _EventModel implements EventModel {
  const _EventModel(
      {required this.id,
      required this.creatorId,
      required this.name,
      required this.vibe,
      required this.radius,
      required this.visibility,
      required this.status,
      required this.attendeeCount,
      required final List<String> attendeeIds,
      required this.creatorName,
      required this.startsAt,
      required this.expiresAt,
      required this.createdAt,
      this.venueId,
      this.description,
      this.creatorPhotoUrl,
      this.venueName,
      @GeoPointConverter() this.venueLocation,
      this.deletedAt})
      : _attendeeIds = attendeeIds;
  factory _EventModel.fromJson(Map<String, dynamic> json) =>
      _$EventModelFromJson(json);

  @override
  final String id;
  @override
  final String creatorId;
  @override
  final String name;
  @override
  final String vibe;
  @override
  final double radius;
  @override
  final String visibility;
  @override
  final String status;
  @override
  final int attendeeCount;
  final List<String> _attendeeIds;
  @override
  List<String> get attendeeIds {
    if (_attendeeIds is EqualUnmodifiableListView) return _attendeeIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attendeeIds);
  }

  @override
  final String creatorName;
  @override
  final DateTime startsAt;
  @override
  final DateTime expiresAt;
  @override
  final DateTime createdAt;
  @override
  final String? venueId;
  @override
  final String? description;
  @override
  final String? creatorPhotoUrl;
  @override
  final String? venueName;
  @override
  @GeoPointConverter()
  final GeoPoint? venueLocation;
  @override
  final DateTime? deletedAt;

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EventModelCopyWith<_EventModel> get copyWith =>
      __$EventModelCopyWithImpl<_EventModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$EventModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EventModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.creatorId, creatorId) ||
                other.creatorId == creatorId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.vibe, vibe) || other.vibe == vibe) &&
            (identical(other.radius, radius) || other.radius == radius) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.attendeeCount, attendeeCount) ||
                other.attendeeCount == attendeeCount) &&
            const DeepCollectionEquality()
                .equals(other._attendeeIds, _attendeeIds) &&
            (identical(other.creatorName, creatorName) ||
                other.creatorName == creatorName) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.venueId, venueId) || other.venueId == venueId) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.creatorPhotoUrl, creatorPhotoUrl) ||
                other.creatorPhotoUrl == creatorPhotoUrl) &&
            (identical(other.venueName, venueName) ||
                other.venueName == venueName) &&
            (identical(other.venueLocation, venueLocation) ||
                other.venueLocation == venueLocation) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        creatorId,
        name,
        vibe,
        radius,
        visibility,
        status,
        attendeeCount,
        const DeepCollectionEquality().hash(_attendeeIds),
        creatorName,
        startsAt,
        expiresAt,
        createdAt,
        venueId,
        description,
        creatorPhotoUrl,
        venueName,
        venueLocation,
        deletedAt
      ]);

  @override
  String toString() {
    return 'EventModel(id: $id, creatorId: $creatorId, name: $name, vibe: $vibe, radius: $radius, visibility: $visibility, status: $status, attendeeCount: $attendeeCount, attendeeIds: $attendeeIds, creatorName: $creatorName, startsAt: $startsAt, expiresAt: $expiresAt, createdAt: $createdAt, venueId: $venueId, description: $description, creatorPhotoUrl: $creatorPhotoUrl, venueName: $venueName, venueLocation: $venueLocation, deletedAt: $deletedAt)';
  }
}

/// @nodoc
abstract mixin class _$EventModelCopyWith<$Res>
    implements $EventModelCopyWith<$Res> {
  factory _$EventModelCopyWith(
          _EventModel value, $Res Function(_EventModel) _then) =
      __$EventModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String creatorId,
      String name,
      String vibe,
      double radius,
      String visibility,
      String status,
      int attendeeCount,
      List<String> attendeeIds,
      String creatorName,
      DateTime startsAt,
      DateTime expiresAt,
      DateTime createdAt,
      String? venueId,
      String? description,
      String? creatorPhotoUrl,
      String? venueName,
      @GeoPointConverter() GeoPoint? venueLocation,
      DateTime? deletedAt});
}

/// @nodoc
class __$EventModelCopyWithImpl<$Res> implements _$EventModelCopyWith<$Res> {
  __$EventModelCopyWithImpl(this._self, this._then);

  final _EventModel _self;
  final $Res Function(_EventModel) _then;

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? creatorId = null,
    Object? name = null,
    Object? vibe = null,
    Object? radius = null,
    Object? visibility = null,
    Object? status = null,
    Object? attendeeCount = null,
    Object? attendeeIds = null,
    Object? creatorName = null,
    Object? startsAt = null,
    Object? expiresAt = null,
    Object? createdAt = null,
    Object? venueId = freezed,
    Object? description = freezed,
    Object? creatorPhotoUrl = freezed,
    Object? venueName = freezed,
    Object? venueLocation = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(_EventModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      creatorId: null == creatorId
          ? _self.creatorId
          : creatorId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      vibe: null == vibe
          ? _self.vibe
          : vibe // ignore: cast_nullable_to_non_nullable
              as String,
      radius: null == radius
          ? _self.radius
          : radius // ignore: cast_nullable_to_non_nullable
              as double,
      visibility: null == visibility
          ? _self.visibility
          : visibility // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      attendeeCount: null == attendeeCount
          ? _self.attendeeCount
          : attendeeCount // ignore: cast_nullable_to_non_nullable
              as int,
      attendeeIds: null == attendeeIds
          ? _self._attendeeIds
          : attendeeIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      creatorName: null == creatorName
          ? _self.creatorName
          : creatorName // ignore: cast_nullable_to_non_nullable
              as String,
      startsAt: null == startsAt
          ? _self.startsAt
          : startsAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      expiresAt: null == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      venueId: freezed == venueId
          ? _self.venueId
          : venueId // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      creatorPhotoUrl: freezed == creatorPhotoUrl
          ? _self.creatorPhotoUrl
          : creatorPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      venueName: freezed == venueName
          ? _self.venueName
          : venueName // ignore: cast_nullable_to_non_nullable
              as String?,
      venueLocation: freezed == venueLocation
          ? _self.venueLocation
          : venueLocation // ignore: cast_nullable_to_non_nullable
              as GeoPoint?,
      deletedAt: freezed == deletedAt
          ? _self.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
