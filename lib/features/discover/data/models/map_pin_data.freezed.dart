// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'map_pin_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MapPinData {
  String get placeId;
  String get name;
  double get latitude;
  double get longitude;
  int get checkInCount;
  bool get isEvent;
  String? get vibeEmoji;

  /// Create a copy of MapPinData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MapPinDataCopyWith<MapPinData> get copyWith =>
      _$MapPinDataCopyWithImpl<MapPinData>(this as MapPinData, _$identity);

  /// Serializes this MapPinData to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MapPinData &&
            (identical(other.placeId, placeId) || other.placeId == placeId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.checkInCount, checkInCount) ||
                other.checkInCount == checkInCount) &&
            (identical(other.isEvent, isEvent) || other.isEvent == isEvent) &&
            (identical(other.vibeEmoji, vibeEmoji) ||
                other.vibeEmoji == vibeEmoji));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, placeId, name, latitude,
      longitude, checkInCount, isEvent, vibeEmoji);

  @override
  String toString() {
    return 'MapPinData(placeId: $placeId, name: $name, latitude: $latitude, longitude: $longitude, checkInCount: $checkInCount, isEvent: $isEvent, vibeEmoji: $vibeEmoji)';
  }
}

/// @nodoc
abstract mixin class $MapPinDataCopyWith<$Res> {
  factory $MapPinDataCopyWith(
          MapPinData value, $Res Function(MapPinData) _then) =
      _$MapPinDataCopyWithImpl;
  @useResult
  $Res call(
      {String placeId,
      String name,
      double latitude,
      double longitude,
      int checkInCount,
      bool isEvent,
      String? vibeEmoji});
}

/// @nodoc
class _$MapPinDataCopyWithImpl<$Res> implements $MapPinDataCopyWith<$Res> {
  _$MapPinDataCopyWithImpl(this._self, this._then);

  final MapPinData _self;
  final $Res Function(MapPinData) _then;

  /// Create a copy of MapPinData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? placeId = null,
    Object? name = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? checkInCount = null,
    Object? isEvent = null,
    Object? vibeEmoji = freezed,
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
      latitude: null == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      checkInCount: null == checkInCount
          ? _self.checkInCount
          : checkInCount // ignore: cast_nullable_to_non_nullable
              as int,
      isEvent: null == isEvent
          ? _self.isEvent
          : isEvent // ignore: cast_nullable_to_non_nullable
              as bool,
      vibeEmoji: freezed == vibeEmoji
          ? _self.vibeEmoji
          : vibeEmoji // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [MapPinData].
extension MapPinDataPatterns on MapPinData {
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
    TResult Function(_MapPinData value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MapPinData() when $default != null:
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
    TResult Function(_MapPinData value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MapPinData():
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
    TResult? Function(_MapPinData value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MapPinData() when $default != null:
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
            double latitude,
            double longitude,
            int checkInCount,
            bool isEvent,
            String? vibeEmoji)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MapPinData() when $default != null:
        return $default(
            _that.placeId,
            _that.name,
            _that.latitude,
            _that.longitude,
            _that.checkInCount,
            _that.isEvent,
            _that.vibeEmoji);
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
    TResult Function(String placeId, String name, double latitude,
            double longitude, int checkInCount, bool isEvent, String? vibeEmoji)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MapPinData():
        return $default(
            _that.placeId,
            _that.name,
            _that.latitude,
            _that.longitude,
            _that.checkInCount,
            _that.isEvent,
            _that.vibeEmoji);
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
            double latitude,
            double longitude,
            int checkInCount,
            bool isEvent,
            String? vibeEmoji)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MapPinData() when $default != null:
        return $default(
            _that.placeId,
            _that.name,
            _that.latitude,
            _that.longitude,
            _that.checkInCount,
            _that.isEvent,
            _that.vibeEmoji);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MapPinData implements MapPinData {
  const _MapPinData(
      {required this.placeId,
      required this.name,
      required this.latitude,
      required this.longitude,
      this.checkInCount = 0,
      this.isEvent = false,
      this.vibeEmoji});
  factory _MapPinData.fromJson(Map<String, dynamic> json) =>
      _$MapPinDataFromJson(json);

  @override
  final String placeId;
  @override
  final String name;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  @JsonKey()
  final int checkInCount;
  @override
  @JsonKey()
  final bool isEvent;
  @override
  final String? vibeEmoji;

  /// Create a copy of MapPinData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MapPinDataCopyWith<_MapPinData> get copyWith =>
      __$MapPinDataCopyWithImpl<_MapPinData>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MapPinDataToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MapPinData &&
            (identical(other.placeId, placeId) || other.placeId == placeId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.checkInCount, checkInCount) ||
                other.checkInCount == checkInCount) &&
            (identical(other.isEvent, isEvent) || other.isEvent == isEvent) &&
            (identical(other.vibeEmoji, vibeEmoji) ||
                other.vibeEmoji == vibeEmoji));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, placeId, name, latitude,
      longitude, checkInCount, isEvent, vibeEmoji);

  @override
  String toString() {
    return 'MapPinData(placeId: $placeId, name: $name, latitude: $latitude, longitude: $longitude, checkInCount: $checkInCount, isEvent: $isEvent, vibeEmoji: $vibeEmoji)';
  }
}

/// @nodoc
abstract mixin class _$MapPinDataCopyWith<$Res>
    implements $MapPinDataCopyWith<$Res> {
  factory _$MapPinDataCopyWith(
          _MapPinData value, $Res Function(_MapPinData) _then) =
      __$MapPinDataCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String placeId,
      String name,
      double latitude,
      double longitude,
      int checkInCount,
      bool isEvent,
      String? vibeEmoji});
}

/// @nodoc
class __$MapPinDataCopyWithImpl<$Res> implements _$MapPinDataCopyWith<$Res> {
  __$MapPinDataCopyWithImpl(this._self, this._then);

  final _MapPinData _self;
  final $Res Function(_MapPinData) _then;

  /// Create a copy of MapPinData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? placeId = null,
    Object? name = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? checkInCount = null,
    Object? isEvent = null,
    Object? vibeEmoji = freezed,
  }) {
    return _then(_MapPinData(
      placeId: null == placeId
          ? _self.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      checkInCount: null == checkInCount
          ? _self.checkInCount
          : checkInCount // ignore: cast_nullable_to_non_nullable
              as int,
      isEvent: null == isEvent
          ? _self.isEvent
          : isEvent // ignore: cast_nullable_to_non_nullable
              as bool,
      vibeEmoji: freezed == vibeEmoji
          ? _self.vibeEmoji
          : vibeEmoji // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
