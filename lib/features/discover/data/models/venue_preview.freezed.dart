// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'venue_preview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VenuePreview {
  String get placeId;
  String get name;
  String get address;
  double? get distance;
  int get checkInCount;
  bool get hasActiveEvent;
  String? get photoUrl;

  /// Create a copy of VenuePreview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VenuePreviewCopyWith<VenuePreview> get copyWith =>
      _$VenuePreviewCopyWithImpl<VenuePreview>(
          this as VenuePreview, _$identity);

  /// Serializes this VenuePreview to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VenuePreview &&
            (identical(other.placeId, placeId) || other.placeId == placeId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.checkInCount, checkInCount) ||
                other.checkInCount == checkInCount) &&
            (identical(other.hasActiveEvent, hasActiveEvent) ||
                other.hasActiveEvent == hasActiveEvent) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, placeId, name, address, distance,
      checkInCount, hasActiveEvent, photoUrl);

  @override
  String toString() {
    return 'VenuePreview(placeId: $placeId, name: $name, address: $address, distance: $distance, checkInCount: $checkInCount, hasActiveEvent: $hasActiveEvent, photoUrl: $photoUrl)';
  }
}

/// @nodoc
abstract mixin class $VenuePreviewCopyWith<$Res> {
  factory $VenuePreviewCopyWith(
          VenuePreview value, $Res Function(VenuePreview) _then) =
      _$VenuePreviewCopyWithImpl;
  @useResult
  $Res call(
      {String placeId,
      String name,
      String address,
      double? distance,
      int checkInCount,
      bool hasActiveEvent,
      String? photoUrl});
}

/// @nodoc
class _$VenuePreviewCopyWithImpl<$Res> implements $VenuePreviewCopyWith<$Res> {
  _$VenuePreviewCopyWithImpl(this._self, this._then);

  final VenuePreview _self;
  final $Res Function(VenuePreview) _then;

  /// Create a copy of VenuePreview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? placeId = null,
    Object? name = null,
    Object? address = null,
    Object? distance = freezed,
    Object? checkInCount = null,
    Object? hasActiveEvent = null,
    Object? photoUrl = freezed,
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
      distance: freezed == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double?,
      checkInCount: null == checkInCount
          ? _self.checkInCount
          : checkInCount // ignore: cast_nullable_to_non_nullable
              as int,
      hasActiveEvent: null == hasActiveEvent
          ? _self.hasActiveEvent
          : hasActiveEvent // ignore: cast_nullable_to_non_nullable
              as bool,
      photoUrl: freezed == photoUrl
          ? _self.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [VenuePreview].
extension VenuePreviewPatterns on VenuePreview {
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
    TResult Function(_VenuePreview value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VenuePreview() when $default != null:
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
    TResult Function(_VenuePreview value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VenuePreview():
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
    TResult? Function(_VenuePreview value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VenuePreview() when $default != null:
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
            double? distance,
            int checkInCount,
            bool hasActiveEvent,
            String? photoUrl)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VenuePreview() when $default != null:
        return $default(
            _that.placeId,
            _that.name,
            _that.address,
            _that.distance,
            _that.checkInCount,
            _that.hasActiveEvent,
            _that.photoUrl);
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
            double? distance,
            int checkInCount,
            bool hasActiveEvent,
            String? photoUrl)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VenuePreview():
        return $default(
            _that.placeId,
            _that.name,
            _that.address,
            _that.distance,
            _that.checkInCount,
            _that.hasActiveEvent,
            _that.photoUrl);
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
            double? distance,
            int checkInCount,
            bool hasActiveEvent,
            String? photoUrl)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VenuePreview() when $default != null:
        return $default(
            _that.placeId,
            _that.name,
            _that.address,
            _that.distance,
            _that.checkInCount,
            _that.hasActiveEvent,
            _that.photoUrl);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _VenuePreview implements VenuePreview {
  const _VenuePreview(
      {required this.placeId,
      required this.name,
      required this.address,
      this.distance,
      this.checkInCount = 0,
      this.hasActiveEvent = false,
      this.photoUrl});
  factory _VenuePreview.fromJson(Map<String, dynamic> json) =>
      _$VenuePreviewFromJson(json);

  @override
  final String placeId;
  @override
  final String name;
  @override
  final String address;
  @override
  final double? distance;
  @override
  @JsonKey()
  final int checkInCount;
  @override
  @JsonKey()
  final bool hasActiveEvent;
  @override
  final String? photoUrl;

  /// Create a copy of VenuePreview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VenuePreviewCopyWith<_VenuePreview> get copyWith =>
      __$VenuePreviewCopyWithImpl<_VenuePreview>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$VenuePreviewToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VenuePreview &&
            (identical(other.placeId, placeId) || other.placeId == placeId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.checkInCount, checkInCount) ||
                other.checkInCount == checkInCount) &&
            (identical(other.hasActiveEvent, hasActiveEvent) ||
                other.hasActiveEvent == hasActiveEvent) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, placeId, name, address, distance,
      checkInCount, hasActiveEvent, photoUrl);

  @override
  String toString() {
    return 'VenuePreview(placeId: $placeId, name: $name, address: $address, distance: $distance, checkInCount: $checkInCount, hasActiveEvent: $hasActiveEvent, photoUrl: $photoUrl)';
  }
}

/// @nodoc
abstract mixin class _$VenuePreviewCopyWith<$Res>
    implements $VenuePreviewCopyWith<$Res> {
  factory _$VenuePreviewCopyWith(
          _VenuePreview value, $Res Function(_VenuePreview) _then) =
      __$VenuePreviewCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String placeId,
      String name,
      String address,
      double? distance,
      int checkInCount,
      bool hasActiveEvent,
      String? photoUrl});
}

/// @nodoc
class __$VenuePreviewCopyWithImpl<$Res>
    implements _$VenuePreviewCopyWith<$Res> {
  __$VenuePreviewCopyWithImpl(this._self, this._then);

  final _VenuePreview _self;
  final $Res Function(_VenuePreview) _then;

  /// Create a copy of VenuePreview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? placeId = null,
    Object? name = null,
    Object? address = null,
    Object? distance = freezed,
    Object? checkInCount = null,
    Object? hasActiveEvent = null,
    Object? photoUrl = freezed,
  }) {
    return _then(_VenuePreview(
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
      distance: freezed == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double?,
      checkInCount: null == checkInCount
          ? _self.checkInCount
          : checkInCount // ignore: cast_nullable_to_non_nullable
              as int,
      hasActiveEvent: null == hasActiveEvent
          ? _self.hasActiveEvent
          : hasActiveEvent // ignore: cast_nullable_to_non_nullable
              as bool,
      photoUrl: freezed == photoUrl
          ? _self.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
