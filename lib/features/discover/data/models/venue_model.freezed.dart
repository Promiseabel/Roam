// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'venue_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VenueModel {
  String get placeId;
  String get name;
  String get address;
  double get latitude;
  double get longitude;
  DateTime get lastRefreshedAt;
  DateTime get createdAt;
  DateTime get updatedAt;
  List<String> get types;
  String? get photoReference;
  int get activeCheckInCount; // Optional viewport bounds (NE / SW corners).
  double? get viewportNeLat;
  double? get viewportNeLng;
  double? get viewportSwLat;
  double? get viewportSwLng;

  /// Create a copy of VenueModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VenueModelCopyWith<VenueModel> get copyWith =>
      _$VenueModelCopyWithImpl<VenueModel>(this as VenueModel, _$identity);

  /// Serializes this VenueModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VenueModel &&
            (identical(other.placeId, placeId) || other.placeId == placeId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.lastRefreshedAt, lastRefreshedAt) ||
                other.lastRefreshedAt == lastRefreshedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other.types, types) &&
            (identical(other.photoReference, photoReference) ||
                other.photoReference == photoReference) &&
            (identical(other.activeCheckInCount, activeCheckInCount) ||
                other.activeCheckInCount == activeCheckInCount) &&
            (identical(other.viewportNeLat, viewportNeLat) ||
                other.viewportNeLat == viewportNeLat) &&
            (identical(other.viewportNeLng, viewportNeLng) ||
                other.viewportNeLng == viewportNeLng) &&
            (identical(other.viewportSwLat, viewportSwLat) ||
                other.viewportSwLat == viewportSwLat) &&
            (identical(other.viewportSwLng, viewportSwLng) ||
                other.viewportSwLng == viewportSwLng));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      placeId,
      name,
      address,
      latitude,
      longitude,
      lastRefreshedAt,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(types),
      photoReference,
      activeCheckInCount,
      viewportNeLat,
      viewportNeLng,
      viewportSwLat,
      viewportSwLng);

  @override
  String toString() {
    return 'VenueModel(placeId: $placeId, name: $name, address: $address, latitude: $latitude, longitude: $longitude, lastRefreshedAt: $lastRefreshedAt, createdAt: $createdAt, updatedAt: $updatedAt, types: $types, photoReference: $photoReference, activeCheckInCount: $activeCheckInCount, viewportNeLat: $viewportNeLat, viewportNeLng: $viewportNeLng, viewportSwLat: $viewportSwLat, viewportSwLng: $viewportSwLng)';
  }
}

/// @nodoc
abstract mixin class $VenueModelCopyWith<$Res> {
  factory $VenueModelCopyWith(
          VenueModel value, $Res Function(VenueModel) _then) =
      _$VenueModelCopyWithImpl;
  @useResult
  $Res call(
      {String placeId,
      String name,
      String address,
      double latitude,
      double longitude,
      DateTime lastRefreshedAt,
      DateTime createdAt,
      DateTime updatedAt,
      List<String> types,
      String? photoReference,
      int activeCheckInCount,
      double? viewportNeLat,
      double? viewportNeLng,
      double? viewportSwLat,
      double? viewportSwLng});
}

/// @nodoc
class _$VenueModelCopyWithImpl<$Res> implements $VenueModelCopyWith<$Res> {
  _$VenueModelCopyWithImpl(this._self, this._then);

  final VenueModel _self;
  final $Res Function(VenueModel) _then;

  /// Create a copy of VenueModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? placeId = null,
    Object? name = null,
    Object? address = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? lastRefreshedAt = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? types = null,
    Object? photoReference = freezed,
    Object? activeCheckInCount = null,
    Object? viewportNeLat = freezed,
    Object? viewportNeLng = freezed,
    Object? viewportSwLat = freezed,
    Object? viewportSwLng = freezed,
  }) {
    return _then(_self.copyWith(
      placeId: null == placeId
          ? _self.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      lastRefreshedAt: null == lastRefreshedAt
          ? _self.lastRefreshedAt
          : lastRefreshedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      types: null == types
          ? _self.types
          : types // ignore: cast_nullable_to_non_nullable
              as List<String>,
      photoReference: freezed == photoReference
          ? _self.photoReference
          : photoReference // ignore: cast_nullable_to_non_nullable
              as String?,
      activeCheckInCount: null == activeCheckInCount
          ? _self.activeCheckInCount
          : activeCheckInCount // ignore: cast_nullable_to_non_nullable
              as int,
      viewportNeLat: freezed == viewportNeLat
          ? _self.viewportNeLat
          : viewportNeLat // ignore: cast_nullable_to_non_nullable
              as double?,
      viewportNeLng: freezed == viewportNeLng
          ? _self.viewportNeLng
          : viewportNeLng // ignore: cast_nullable_to_non_nullable
              as double?,
      viewportSwLat: freezed == viewportSwLat
          ? _self.viewportSwLat
          : viewportSwLat // ignore: cast_nullable_to_non_nullable
              as double?,
      viewportSwLng: freezed == viewportSwLng
          ? _self.viewportSwLng
          : viewportSwLng // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// Adds pattern-matching-related methods to [VenueModel].
extension VenueModelPatterns on VenueModel {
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
    TResult Function(_VenueModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VenueModel() when $default != null:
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
    TResult Function(_VenueModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VenueModel():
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
    TResult? Function(_VenueModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VenueModel() when $default != null:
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
            String placeId,
            String name,
            String address,
            double latitude,
            double longitude,
            DateTime lastRefreshedAt,
            DateTime createdAt,
            DateTime updatedAt,
            List<String> types,
            String? photoReference,
            int activeCheckInCount,
            double? viewportNeLat,
            double? viewportNeLng,
            double? viewportSwLat,
            double? viewportSwLng)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VenueModel() when $default != null:
        return $default(
            _that.placeId,
            _that.name,
            _that.address,
            _that.latitude,
            _that.longitude,
            _that.lastRefreshedAt,
            _that.createdAt,
            _that.updatedAt,
            _that.types,
            _that.photoReference,
            _that.activeCheckInCount,
            _that.viewportNeLat,
            _that.viewportNeLng,
            _that.viewportSwLat,
            _that.viewportSwLng);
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
            String placeId,
            String name,
            String address,
            double latitude,
            double longitude,
            DateTime lastRefreshedAt,
            DateTime createdAt,
            DateTime updatedAt,
            List<String> types,
            String? photoReference,
            int activeCheckInCount,
            double? viewportNeLat,
            double? viewportNeLng,
            double? viewportSwLat,
            double? viewportSwLng)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VenueModel():
        return $default(
            _that.placeId,
            _that.name,
            _that.address,
            _that.latitude,
            _that.longitude,
            _that.lastRefreshedAt,
            _that.createdAt,
            _that.updatedAt,
            _that.types,
            _that.photoReference,
            _that.activeCheckInCount,
            _that.viewportNeLat,
            _that.viewportNeLng,
            _that.viewportSwLat,
            _that.viewportSwLng);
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
            String placeId,
            String name,
            String address,
            double latitude,
            double longitude,
            DateTime lastRefreshedAt,
            DateTime createdAt,
            DateTime updatedAt,
            List<String> types,
            String? photoReference,
            int activeCheckInCount,
            double? viewportNeLat,
            double? viewportNeLng,
            double? viewportSwLat,
            double? viewportSwLng)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VenueModel() when $default != null:
        return $default(
            _that.placeId,
            _that.name,
            _that.address,
            _that.latitude,
            _that.longitude,
            _that.lastRefreshedAt,
            _that.createdAt,
            _that.updatedAt,
            _that.types,
            _that.photoReference,
            _that.activeCheckInCount,
            _that.viewportNeLat,
            _that.viewportNeLng,
            _that.viewportSwLat,
            _that.viewportSwLng);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VenueModel implements VenueModel {
  const _VenueModel(
      {required this.placeId,
      required this.name,
      required this.address,
      required this.latitude,
      required this.longitude,
      required this.lastRefreshedAt,
      required this.createdAt,
      required this.updatedAt,
      final List<String> types = const [],
      this.photoReference,
      this.activeCheckInCount = 0,
      this.viewportNeLat,
      this.viewportNeLng,
      this.viewportSwLat,
      this.viewportSwLng})
      : _types = types;
  factory _VenueModel.fromJson(Map<String, dynamic> json) =>
      _$VenueModelFromJson(json);

  @override
  final String placeId;
  @override
  final String name;
  @override
  final String address;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final DateTime lastRefreshedAt;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  final List<String> _types;
  @override
  @JsonKey()
  List<String> get types {
    if (_types is EqualUnmodifiableListView) return _types;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_types);
  }

  @override
  final String? photoReference;
  @override
  @JsonKey()
  final int activeCheckInCount;
// Optional viewport bounds (NE / SW corners).
  @override
  final double? viewportNeLat;
  @override
  final double? viewportNeLng;
  @override
  final double? viewportSwLat;
  @override
  final double? viewportSwLng;

  /// Create a copy of VenueModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VenueModelCopyWith<_VenueModel> get copyWith =>
      __$VenueModelCopyWithImpl<_VenueModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$VenueModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VenueModel &&
            (identical(other.placeId, placeId) || other.placeId == placeId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.lastRefreshedAt, lastRefreshedAt) ||
                other.lastRefreshedAt == lastRefreshedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other._types, _types) &&
            (identical(other.photoReference, photoReference) ||
                other.photoReference == photoReference) &&
            (identical(other.activeCheckInCount, activeCheckInCount) ||
                other.activeCheckInCount == activeCheckInCount) &&
            (identical(other.viewportNeLat, viewportNeLat) ||
                other.viewportNeLat == viewportNeLat) &&
            (identical(other.viewportNeLng, viewportNeLng) ||
                other.viewportNeLng == viewportNeLng) &&
            (identical(other.viewportSwLat, viewportSwLat) ||
                other.viewportSwLat == viewportSwLat) &&
            (identical(other.viewportSwLng, viewportSwLng) ||
                other.viewportSwLng == viewportSwLng));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      placeId,
      name,
      address,
      latitude,
      longitude,
      lastRefreshedAt,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(_types),
      photoReference,
      activeCheckInCount,
      viewportNeLat,
      viewportNeLng,
      viewportSwLat,
      viewportSwLng);

  @override
  String toString() {
    return 'VenueModel(placeId: $placeId, name: $name, address: $address, latitude: $latitude, longitude: $longitude, lastRefreshedAt: $lastRefreshedAt, createdAt: $createdAt, updatedAt: $updatedAt, types: $types, photoReference: $photoReference, activeCheckInCount: $activeCheckInCount, viewportNeLat: $viewportNeLat, viewportNeLng: $viewportNeLng, viewportSwLat: $viewportSwLat, viewportSwLng: $viewportSwLng)';
  }
}

/// @nodoc
abstract mixin class _$VenueModelCopyWith<$Res>
    implements $VenueModelCopyWith<$Res> {
  factory _$VenueModelCopyWith(
          _VenueModel value, $Res Function(_VenueModel) _then) =
      __$VenueModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String placeId,
      String name,
      String address,
      double latitude,
      double longitude,
      DateTime lastRefreshedAt,
      DateTime createdAt,
      DateTime updatedAt,
      List<String> types,
      String? photoReference,
      int activeCheckInCount,
      double? viewportNeLat,
      double? viewportNeLng,
      double? viewportSwLat,
      double? viewportSwLng});
}

/// @nodoc
class __$VenueModelCopyWithImpl<$Res> implements _$VenueModelCopyWith<$Res> {
  __$VenueModelCopyWithImpl(this._self, this._then);

  final _VenueModel _self;
  final $Res Function(_VenueModel) _then;

  /// Create a copy of VenueModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? placeId = null,
    Object? name = null,
    Object? address = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? lastRefreshedAt = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? types = null,
    Object? photoReference = freezed,
    Object? activeCheckInCount = null,
    Object? viewportNeLat = freezed,
    Object? viewportNeLng = freezed,
    Object? viewportSwLat = freezed,
    Object? viewportSwLng = freezed,
  }) {
    return _then(_VenueModel(
      placeId: null == placeId
          ? _self.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      lastRefreshedAt: null == lastRefreshedAt
          ? _self.lastRefreshedAt
          : lastRefreshedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      types: null == types
          ? _self._types
          : types // ignore: cast_nullable_to_non_nullable
              as List<String>,
      photoReference: freezed == photoReference
          ? _self.photoReference
          : photoReference // ignore: cast_nullable_to_non_nullable
              as String?,
      activeCheckInCount: null == activeCheckInCount
          ? _self.activeCheckInCount
          : activeCheckInCount // ignore: cast_nullable_to_non_nullable
              as int,
      viewportNeLat: freezed == viewportNeLat
          ? _self.viewportNeLat
          : viewportNeLat // ignore: cast_nullable_to_non_nullable
              as double?,
      viewportNeLng: freezed == viewportNeLng
          ? _self.viewportNeLng
          : viewportNeLng // ignore: cast_nullable_to_non_nullable
              as double?,
      viewportSwLat: freezed == viewportSwLat
          ? _self.viewportSwLat
          : viewportSwLat // ignore: cast_nullable_to_non_nullable
              as double?,
      viewportSwLng: freezed == viewportSwLng
          ? _self.viewportSwLng
          : viewportSwLng // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

// dart format on
