// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discover_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DiscoverState {
  List<VenueModel> get venues;
  List<MapPinData> get pins;
  List<PlacePrediction> get autocompleteResults;
  bool get isLoading;
  String? get error;
  double? get userLat;
  double? get userLng;
  String? get selectedVenueId;

  /// Create a copy of DiscoverState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DiscoverStateCopyWith<DiscoverState> get copyWith =>
      _$DiscoverStateCopyWithImpl<DiscoverState>(
          this as DiscoverState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DiscoverState &&
            const DeepCollectionEquality().equals(other.venues, venues) &&
            const DeepCollectionEquality().equals(other.pins, pins) &&
            const DeepCollectionEquality()
                .equals(other.autocompleteResults, autocompleteResults) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.userLat, userLat) || other.userLat == userLat) &&
            (identical(other.userLng, userLng) || other.userLng == userLng) &&
            (identical(other.selectedVenueId, selectedVenueId) ||
                other.selectedVenueId == selectedVenueId));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(venues),
      const DeepCollectionEquality().hash(pins),
      const DeepCollectionEquality().hash(autocompleteResults),
      isLoading,
      error,
      userLat,
      userLng,
      selectedVenueId);

  @override
  String toString() {
    return 'DiscoverState(venues: $venues, pins: $pins, autocompleteResults: $autocompleteResults, isLoading: $isLoading, error: $error, userLat: $userLat, userLng: $userLng, selectedVenueId: $selectedVenueId)';
  }
}

/// @nodoc
abstract mixin class $DiscoverStateCopyWith<$Res> {
  factory $DiscoverStateCopyWith(
          DiscoverState value, $Res Function(DiscoverState) _then) =
      _$DiscoverStateCopyWithImpl;
  @useResult
  $Res call(
      {List<VenueModel> venues,
      List<MapPinData> pins,
      List<PlacePrediction> autocompleteResults,
      bool isLoading,
      String? error,
      double? userLat,
      double? userLng,
      String? selectedVenueId});
}

/// @nodoc
class _$DiscoverStateCopyWithImpl<$Res>
    implements $DiscoverStateCopyWith<$Res> {
  _$DiscoverStateCopyWithImpl(this._self, this._then);

  final DiscoverState _self;
  final $Res Function(DiscoverState) _then;

  /// Create a copy of DiscoverState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? venues = null,
    Object? pins = null,
    Object? autocompleteResults = null,
    Object? isLoading = null,
    Object? error = freezed,
    Object? userLat = freezed,
    Object? userLng = freezed,
    Object? selectedVenueId = freezed,
  }) {
    return _then(_self.copyWith(
      venues: null == venues
          ? _self.venues
          : venues // ignore: cast_nullable_to_non_nullable
              as List<VenueModel>,
      pins: null == pins
          ? _self.pins
          : pins // ignore: cast_nullable_to_non_nullable
              as List<MapPinData>,
      autocompleteResults: null == autocompleteResults
          ? _self.autocompleteResults
          : autocompleteResults // ignore: cast_nullable_to_non_nullable
              as List<PlacePrediction>,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      userLat: freezed == userLat
          ? _self.userLat
          : userLat // ignore: cast_nullable_to_non_nullable
              as double?,
      userLng: freezed == userLng
          ? _self.userLng
          : userLng // ignore: cast_nullable_to_non_nullable
              as double?,
      selectedVenueId: freezed == selectedVenueId
          ? _self.selectedVenueId
          : selectedVenueId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [DiscoverState].
extension DiscoverStatePatterns on DiscoverState {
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
    TResult Function(_DiscoverState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DiscoverState() when $default != null:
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
    TResult Function(_DiscoverState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverState():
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
    TResult? Function(_DiscoverState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverState() when $default != null:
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
            List<VenueModel> venues,
            List<MapPinData> pins,
            List<PlacePrediction> autocompleteResults,
            bool isLoading,
            String? error,
            double? userLat,
            double? userLng,
            String? selectedVenueId)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DiscoverState() when $default != null:
        return $default(
            _that.venues,
            _that.pins,
            _that.autocompleteResults,
            _that.isLoading,
            _that.error,
            _that.userLat,
            _that.userLng,
            _that.selectedVenueId);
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
            List<VenueModel> venues,
            List<MapPinData> pins,
            List<PlacePrediction> autocompleteResults,
            bool isLoading,
            String? error,
            double? userLat,
            double? userLng,
            String? selectedVenueId)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverState():
        return $default(
            _that.venues,
            _that.pins,
            _that.autocompleteResults,
            _that.isLoading,
            _that.error,
            _that.userLat,
            _that.userLng,
            _that.selectedVenueId);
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
            List<VenueModel> venues,
            List<MapPinData> pins,
            List<PlacePrediction> autocompleteResults,
            bool isLoading,
            String? error,
            double? userLat,
            double? userLng,
            String? selectedVenueId)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DiscoverState() when $default != null:
        return $default(
            _that.venues,
            _that.pins,
            _that.autocompleteResults,
            _that.isLoading,
            _that.error,
            _that.userLat,
            _that.userLng,
            _that.selectedVenueId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DiscoverState implements DiscoverState {
  const _DiscoverState(
      {required final List<VenueModel> venues,
      required final List<MapPinData> pins,
      final List<PlacePrediction> autocompleteResults = const [],
      this.isLoading = false,
      this.error,
      this.userLat,
      this.userLng,
      this.selectedVenueId})
      : _venues = venues,
        _pins = pins,
        _autocompleteResults = autocompleteResults;

  final List<VenueModel> _venues;
  @override
  List<VenueModel> get venues {
    if (_venues is EqualUnmodifiableListView) return _venues;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_venues);
  }

  final List<MapPinData> _pins;
  @override
  List<MapPinData> get pins {
    if (_pins is EqualUnmodifiableListView) return _pins;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pins);
  }

  final List<PlacePrediction> _autocompleteResults;
  @override
  @JsonKey()
  List<PlacePrediction> get autocompleteResults {
    if (_autocompleteResults is EqualUnmodifiableListView)
      return _autocompleteResults;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_autocompleteResults);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final String? error;
  @override
  final double? userLat;
  @override
  final double? userLng;
  @override
  final String? selectedVenueId;

  /// Create a copy of DiscoverState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DiscoverStateCopyWith<_DiscoverState> get copyWith =>
      __$DiscoverStateCopyWithImpl<_DiscoverState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DiscoverState &&
            const DeepCollectionEquality().equals(other._venues, _venues) &&
            const DeepCollectionEquality().equals(other._pins, _pins) &&
            const DeepCollectionEquality()
                .equals(other._autocompleteResults, _autocompleteResults) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.userLat, userLat) || other.userLat == userLat) &&
            (identical(other.userLng, userLng) || other.userLng == userLng) &&
            (identical(other.selectedVenueId, selectedVenueId) ||
                other.selectedVenueId == selectedVenueId));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_venues),
      const DeepCollectionEquality().hash(_pins),
      const DeepCollectionEquality().hash(_autocompleteResults),
      isLoading,
      error,
      userLat,
      userLng,
      selectedVenueId);

  @override
  String toString() {
    return 'DiscoverState(venues: $venues, pins: $pins, autocompleteResults: $autocompleteResults, isLoading: $isLoading, error: $error, userLat: $userLat, userLng: $userLng, selectedVenueId: $selectedVenueId)';
  }
}

/// @nodoc
abstract mixin class _$DiscoverStateCopyWith<$Res>
    implements $DiscoverStateCopyWith<$Res> {
  factory _$DiscoverStateCopyWith(
          _DiscoverState value, $Res Function(_DiscoverState) _then) =
      __$DiscoverStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<VenueModel> venues,
      List<MapPinData> pins,
      List<PlacePrediction> autocompleteResults,
      bool isLoading,
      String? error,
      double? userLat,
      double? userLng,
      String? selectedVenueId});
}

/// @nodoc
class __$DiscoverStateCopyWithImpl<$Res>
    implements _$DiscoverStateCopyWith<$Res> {
  __$DiscoverStateCopyWithImpl(this._self, this._then);

  final _DiscoverState _self;
  final $Res Function(_DiscoverState) _then;

  /// Create a copy of DiscoverState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? venues = null,
    Object? pins = null,
    Object? autocompleteResults = null,
    Object? isLoading = null,
    Object? error = freezed,
    Object? userLat = freezed,
    Object? userLng = freezed,
    Object? selectedVenueId = freezed,
  }) {
    return _then(_DiscoverState(
      venues: null == venues
          ? _self._venues
          : venues // ignore: cast_nullable_to_non_nullable
              as List<VenueModel>,
      pins: null == pins
          ? _self._pins
          : pins // ignore: cast_nullable_to_non_nullable
              as List<MapPinData>,
      autocompleteResults: null == autocompleteResults
          ? _self._autocompleteResults
          : autocompleteResults // ignore: cast_nullable_to_non_nullable
              as List<PlacePrediction>,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      userLat: freezed == userLat
          ? _self.userLat
          : userLat // ignore: cast_nullable_to_non_nullable
              as double?,
      userLng: freezed == userLng
          ? _self.userLng
          : userLng // ignore: cast_nullable_to_non_nullable
              as double?,
      selectedVenueId: freezed == selectedVenueId
          ? _self.selectedVenueId
          : selectedVenueId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
