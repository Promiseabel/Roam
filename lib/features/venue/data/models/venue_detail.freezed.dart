// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'venue_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VenueDetail {
  VenueModel get venue;
  List<CheckInModel> get activeCheckIns;
  List<dynamic> get activeEvents;
  bool get isUserCheckedIn;
  double? get userDistance;

  /// Create a copy of VenueDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VenueDetailCopyWith<VenueDetail> get copyWith =>
      _$VenueDetailCopyWithImpl<VenueDetail>(this as VenueDetail, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VenueDetail &&
            (identical(other.venue, venue) || other.venue == venue) &&
            const DeepCollectionEquality()
                .equals(other.activeCheckIns, activeCheckIns) &&
            const DeepCollectionEquality()
                .equals(other.activeEvents, activeEvents) &&
            (identical(other.isUserCheckedIn, isUserCheckedIn) ||
                other.isUserCheckedIn == isUserCheckedIn) &&
            (identical(other.userDistance, userDistance) ||
                other.userDistance == userDistance));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      venue,
      const DeepCollectionEquality().hash(activeCheckIns),
      const DeepCollectionEquality().hash(activeEvents),
      isUserCheckedIn,
      userDistance);

  @override
  String toString() {
    return 'VenueDetail(venue: $venue, activeCheckIns: $activeCheckIns, activeEvents: $activeEvents, isUserCheckedIn: $isUserCheckedIn, userDistance: $userDistance)';
  }
}

/// @nodoc
abstract mixin class $VenueDetailCopyWith<$Res> {
  factory $VenueDetailCopyWith(
          VenueDetail value, $Res Function(VenueDetail) _then) =
      _$VenueDetailCopyWithImpl;
  @useResult
  $Res call(
      {VenueModel venue,
      List<CheckInModel> activeCheckIns,
      List<dynamic> activeEvents,
      bool isUserCheckedIn,
      double? userDistance});

  $VenueModelCopyWith<$Res> get venue;
}

/// @nodoc
class _$VenueDetailCopyWithImpl<$Res> implements $VenueDetailCopyWith<$Res> {
  _$VenueDetailCopyWithImpl(this._self, this._then);

  final VenueDetail _self;
  final $Res Function(VenueDetail) _then;

  /// Create a copy of VenueDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? venue = null,
    Object? activeCheckIns = null,
    Object? activeEvents = null,
    Object? isUserCheckedIn = null,
    Object? userDistance = freezed,
  }) {
    return _then(_self.copyWith(
      venue: null == venue
          ? _self.venue
          : venue // ignore: cast_nullable_to_non_nullable
              as VenueModel,
      activeCheckIns: null == activeCheckIns
          ? _self.activeCheckIns
          : activeCheckIns // ignore: cast_nullable_to_non_nullable
              as List<CheckInModel>,
      activeEvents: null == activeEvents
          ? _self.activeEvents
          : activeEvents // ignore: cast_nullable_to_non_nullable
              as List<dynamic>,
      isUserCheckedIn: null == isUserCheckedIn
          ? _self.isUserCheckedIn
          : isUserCheckedIn // ignore: cast_nullable_to_non_nullable
              as bool,
      userDistance: freezed == userDistance
          ? _self.userDistance
          : userDistance // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }

  /// Create a copy of VenueDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VenueModelCopyWith<$Res> get venue {
    return $VenueModelCopyWith<$Res>(_self.venue, (value) {
      return _then(_self.copyWith(venue: value));
    });
  }
}

/// Adds pattern-matching-related methods to [VenueDetail].
extension VenueDetailPatterns on VenueDetail {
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
    TResult Function(_VenueDetail value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VenueDetail() when $default != null:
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
    TResult Function(_VenueDetail value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VenueDetail():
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
    TResult? Function(_VenueDetail value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VenueDetail() when $default != null:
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
            VenueModel venue,
            List<CheckInModel> activeCheckIns,
            List<dynamic> activeEvents,
            bool isUserCheckedIn,
            double? userDistance)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VenueDetail() when $default != null:
        return $default(_that.venue, _that.activeCheckIns, _that.activeEvents,
            _that.isUserCheckedIn, _that.userDistance);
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
            VenueModel venue,
            List<CheckInModel> activeCheckIns,
            List<dynamic> activeEvents,
            bool isUserCheckedIn,
            double? userDistance)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VenueDetail():
        return $default(_that.venue, _that.activeCheckIns, _that.activeEvents,
            _that.isUserCheckedIn, _that.userDistance);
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
            VenueModel venue,
            List<CheckInModel> activeCheckIns,
            List<dynamic> activeEvents,
            bool isUserCheckedIn,
            double? userDistance)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VenueDetail() when $default != null:
        return $default(_that.venue, _that.activeCheckIns, _that.activeEvents,
            _that.isUserCheckedIn, _that.userDistance);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VenueDetail implements VenueDetail {
  const _VenueDetail(
      {required this.venue,
      required final List<CheckInModel> activeCheckIns,
      final List<dynamic> activeEvents = const [],
      this.isUserCheckedIn = false,
      this.userDistance})
      : _activeCheckIns = activeCheckIns,
        _activeEvents = activeEvents;

  @override
  final VenueModel venue;
  final List<CheckInModel> _activeCheckIns;
  @override
  List<CheckInModel> get activeCheckIns {
    if (_activeCheckIns is EqualUnmodifiableListView) return _activeCheckIns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activeCheckIns);
  }

  final List<dynamic> _activeEvents;
  @override
  @JsonKey()
  List<dynamic> get activeEvents {
    if (_activeEvents is EqualUnmodifiableListView) return _activeEvents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activeEvents);
  }

  @override
  @JsonKey()
  final bool isUserCheckedIn;
  @override
  final double? userDistance;

  /// Create a copy of VenueDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VenueDetailCopyWith<_VenueDetail> get copyWith =>
      __$VenueDetailCopyWithImpl<_VenueDetail>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VenueDetail &&
            (identical(other.venue, venue) || other.venue == venue) &&
            const DeepCollectionEquality()
                .equals(other._activeCheckIns, _activeCheckIns) &&
            const DeepCollectionEquality()
                .equals(other._activeEvents, _activeEvents) &&
            (identical(other.isUserCheckedIn, isUserCheckedIn) ||
                other.isUserCheckedIn == isUserCheckedIn) &&
            (identical(other.userDistance, userDistance) ||
                other.userDistance == userDistance));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      venue,
      const DeepCollectionEquality().hash(_activeCheckIns),
      const DeepCollectionEquality().hash(_activeEvents),
      isUserCheckedIn,
      userDistance);

  @override
  String toString() {
    return 'VenueDetail(venue: $venue, activeCheckIns: $activeCheckIns, activeEvents: $activeEvents, isUserCheckedIn: $isUserCheckedIn, userDistance: $userDistance)';
  }
}

/// @nodoc
abstract mixin class _$VenueDetailCopyWith<$Res>
    implements $VenueDetailCopyWith<$Res> {
  factory _$VenueDetailCopyWith(
          _VenueDetail value, $Res Function(_VenueDetail) _then) =
      __$VenueDetailCopyWithImpl;
  @override
  @useResult
  $Res call(
      {VenueModel venue,
      List<CheckInModel> activeCheckIns,
      List<dynamic> activeEvents,
      bool isUserCheckedIn,
      double? userDistance});

  @override
  $VenueModelCopyWith<$Res> get venue;
}

/// @nodoc
class __$VenueDetailCopyWithImpl<$Res> implements _$VenueDetailCopyWith<$Res> {
  __$VenueDetailCopyWithImpl(this._self, this._then);

  final _VenueDetail _self;
  final $Res Function(_VenueDetail) _then;

  /// Create a copy of VenueDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? venue = null,
    Object? activeCheckIns = null,
    Object? activeEvents = null,
    Object? isUserCheckedIn = null,
    Object? userDistance = freezed,
  }) {
    return _then(_VenueDetail(
      venue: null == venue
          ? _self.venue
          : venue // ignore: cast_nullable_to_non_nullable
              as VenueModel,
      activeCheckIns: null == activeCheckIns
          ? _self._activeCheckIns
          : activeCheckIns // ignore: cast_nullable_to_non_nullable
              as List<CheckInModel>,
      activeEvents: null == activeEvents
          ? _self._activeEvents
          : activeEvents // ignore: cast_nullable_to_non_nullable
              as List<dynamic>,
      isUserCheckedIn: null == isUserCheckedIn
          ? _self.isUserCheckedIn
          : isUserCheckedIn // ignore: cast_nullable_to_non_nullable
              as bool,
      userDistance: freezed == userDistance
          ? _self.userDistance
          : userDistance // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }

  /// Create a copy of VenueDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $VenueModelCopyWith<$Res> get venue {
    return $VenueModelCopyWith<$Res>(_self.venue, (value) {
      return _then(_self.copyWith(venue: value));
    });
  }
}

// dart format on
