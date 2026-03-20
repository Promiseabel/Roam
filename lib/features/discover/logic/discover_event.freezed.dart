// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discover_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DiscoverEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DiscoverEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverEvent()';
  }
}

/// @nodoc
class $DiscoverEventCopyWith<$Res> {
  $DiscoverEventCopyWith(DiscoverEvent _, $Res Function(DiscoverEvent) __);
}

/// Adds pattern-matching-related methods to [DiscoverEvent].
extension DiscoverEventPatterns on DiscoverEvent {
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
  TResult maybeMap<TResult extends Object?>({
    TResult Function(DiscoverStarted value)? started,
    TResult Function(DiscoverMapMoved value)? mapMoved,
    TResult Function(DiscoverVenueSelected value)? venueSelected,
    TResult Function(DiscoverSearchQueryChanged value)? searchQueryChanged,
    TResult Function(DiscoverErrorCleared value)? errorCleared,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case DiscoverStarted() when started != null:
        return started(_that);
      case DiscoverMapMoved() when mapMoved != null:
        return mapMoved(_that);
      case DiscoverVenueSelected() when venueSelected != null:
        return venueSelected(_that);
      case DiscoverSearchQueryChanged() when searchQueryChanged != null:
        return searchQueryChanged(_that);
      case DiscoverErrorCleared() when errorCleared != null:
        return errorCleared(_that);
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
  TResult map<TResult extends Object?>({
    required TResult Function(DiscoverStarted value) started,
    required TResult Function(DiscoverMapMoved value) mapMoved,
    required TResult Function(DiscoverVenueSelected value) venueSelected,
    required TResult Function(DiscoverSearchQueryChanged value)
        searchQueryChanged,
    required TResult Function(DiscoverErrorCleared value) errorCleared,
  }) {
    final _that = this;
    switch (_that) {
      case DiscoverStarted():
        return started(_that);
      case DiscoverMapMoved():
        return mapMoved(_that);
      case DiscoverVenueSelected():
        return venueSelected(_that);
      case DiscoverSearchQueryChanged():
        return searchQueryChanged(_that);
      case DiscoverErrorCleared():
        return errorCleared(_that);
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
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(DiscoverStarted value)? started,
    TResult? Function(DiscoverMapMoved value)? mapMoved,
    TResult? Function(DiscoverVenueSelected value)? venueSelected,
    TResult? Function(DiscoverSearchQueryChanged value)? searchQueryChanged,
    TResult? Function(DiscoverErrorCleared value)? errorCleared,
  }) {
    final _that = this;
    switch (_that) {
      case DiscoverStarted() when started != null:
        return started(_that);
      case DiscoverMapMoved() when mapMoved != null:
        return mapMoved(_that);
      case DiscoverVenueSelected() when venueSelected != null:
        return venueSelected(_that);
      case DiscoverSearchQueryChanged() when searchQueryChanged != null:
        return searchQueryChanged(_that);
      case DiscoverErrorCleared() when errorCleared != null:
        return errorCleared(_that);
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
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(LatLngBounds bounds)? mapMoved,
    TResult Function(String venueId)? venueSelected,
    TResult Function(String query)? searchQueryChanged,
    TResult Function()? errorCleared,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case DiscoverStarted() when started != null:
        return started();
      case DiscoverMapMoved() when mapMoved != null:
        return mapMoved(_that.bounds);
      case DiscoverVenueSelected() when venueSelected != null:
        return venueSelected(_that.venueId);
      case DiscoverSearchQueryChanged() when searchQueryChanged != null:
        return searchQueryChanged(_that.query);
      case DiscoverErrorCleared() when errorCleared != null:
        return errorCleared();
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
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(LatLngBounds bounds) mapMoved,
    required TResult Function(String venueId) venueSelected,
    required TResult Function(String query) searchQueryChanged,
    required TResult Function() errorCleared,
  }) {
    final _that = this;
    switch (_that) {
      case DiscoverStarted():
        return started();
      case DiscoverMapMoved():
        return mapMoved(_that.bounds);
      case DiscoverVenueSelected():
        return venueSelected(_that.venueId);
      case DiscoverSearchQueryChanged():
        return searchQueryChanged(_that.query);
      case DiscoverErrorCleared():
        return errorCleared();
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
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(LatLngBounds bounds)? mapMoved,
    TResult? Function(String venueId)? venueSelected,
    TResult? Function(String query)? searchQueryChanged,
    TResult? Function()? errorCleared,
  }) {
    final _that = this;
    switch (_that) {
      case DiscoverStarted() when started != null:
        return started();
      case DiscoverMapMoved() when mapMoved != null:
        return mapMoved(_that.bounds);
      case DiscoverVenueSelected() when venueSelected != null:
        return venueSelected(_that.venueId);
      case DiscoverSearchQueryChanged() when searchQueryChanged != null:
        return searchQueryChanged(_that.query);
      case DiscoverErrorCleared() when errorCleared != null:
        return errorCleared();
      case _:
        return null;
    }
  }
}

/// @nodoc

class DiscoverStarted implements DiscoverEvent {
  const DiscoverStarted();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DiscoverStarted);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverEvent.started()';
  }
}

/// @nodoc

class DiscoverMapMoved implements DiscoverEvent {
  const DiscoverMapMoved({required this.bounds});

  final LatLngBounds bounds;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DiscoverMapMovedCopyWith<DiscoverMapMoved> get copyWith =>
      _$DiscoverMapMovedCopyWithImpl<DiscoverMapMoved>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DiscoverMapMoved &&
            (identical(other.bounds, bounds) || other.bounds == bounds));
  }

  @override
  int get hashCode => Object.hash(runtimeType, bounds);

  @override
  String toString() {
    return 'DiscoverEvent.mapMoved(bounds: $bounds)';
  }
}

/// @nodoc
abstract mixin class $DiscoverMapMovedCopyWith<$Res>
    implements $DiscoverEventCopyWith<$Res> {
  factory $DiscoverMapMovedCopyWith(
          DiscoverMapMoved value, $Res Function(DiscoverMapMoved) _then) =
      _$DiscoverMapMovedCopyWithImpl;
  @useResult
  $Res call({LatLngBounds bounds});
}

/// @nodoc
class _$DiscoverMapMovedCopyWithImpl<$Res>
    implements $DiscoverMapMovedCopyWith<$Res> {
  _$DiscoverMapMovedCopyWithImpl(this._self, this._then);

  final DiscoverMapMoved _self;
  final $Res Function(DiscoverMapMoved) _then;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? bounds = null,
  }) {
    return _then(DiscoverMapMoved(
      bounds: null == bounds
          ? _self.bounds
          : bounds // ignore: cast_nullable_to_non_nullable
              as LatLngBounds,
    ));
  }
}

/// @nodoc

class DiscoverVenueSelected implements DiscoverEvent {
  const DiscoverVenueSelected(this.venueId);

  final String venueId;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DiscoverVenueSelectedCopyWith<DiscoverVenueSelected> get copyWith =>
      _$DiscoverVenueSelectedCopyWithImpl<DiscoverVenueSelected>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DiscoverVenueSelected &&
            (identical(other.venueId, venueId) || other.venueId == venueId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, venueId);

  @override
  String toString() {
    return 'DiscoverEvent.venueSelected(venueId: $venueId)';
  }
}

/// @nodoc
abstract mixin class $DiscoverVenueSelectedCopyWith<$Res>
    implements $DiscoverEventCopyWith<$Res> {
  factory $DiscoverVenueSelectedCopyWith(DiscoverVenueSelected value,
          $Res Function(DiscoverVenueSelected) _then) =
      _$DiscoverVenueSelectedCopyWithImpl;
  @useResult
  $Res call({String venueId});
}

/// @nodoc
class _$DiscoverVenueSelectedCopyWithImpl<$Res>
    implements $DiscoverVenueSelectedCopyWith<$Res> {
  _$DiscoverVenueSelectedCopyWithImpl(this._self, this._then);

  final DiscoverVenueSelected _self;
  final $Res Function(DiscoverVenueSelected) _then;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? venueId = null,
  }) {
    return _then(DiscoverVenueSelected(
      null == venueId
          ? _self.venueId
          : venueId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class DiscoverSearchQueryChanged implements DiscoverEvent {
  const DiscoverSearchQueryChanged(this.query);

  final String query;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DiscoverSearchQueryChangedCopyWith<DiscoverSearchQueryChanged>
      get copyWith =>
          _$DiscoverSearchQueryChangedCopyWithImpl<DiscoverSearchQueryChanged>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DiscoverSearchQueryChanged &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  @override
  String toString() {
    return 'DiscoverEvent.searchQueryChanged(query: $query)';
  }
}

/// @nodoc
abstract mixin class $DiscoverSearchQueryChangedCopyWith<$Res>
    implements $DiscoverEventCopyWith<$Res> {
  factory $DiscoverSearchQueryChangedCopyWith(DiscoverSearchQueryChanged value,
          $Res Function(DiscoverSearchQueryChanged) _then) =
      _$DiscoverSearchQueryChangedCopyWithImpl;
  @useResult
  $Res call({String query});
}

/// @nodoc
class _$DiscoverSearchQueryChangedCopyWithImpl<$Res>
    implements $DiscoverSearchQueryChangedCopyWith<$Res> {
  _$DiscoverSearchQueryChangedCopyWithImpl(this._self, this._then);

  final DiscoverSearchQueryChanged _self;
  final $Res Function(DiscoverSearchQueryChanged) _then;

  /// Create a copy of DiscoverEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? query = null,
  }) {
    return _then(DiscoverSearchQueryChanged(
      null == query
          ? _self.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class DiscoverErrorCleared implements DiscoverEvent {
  const DiscoverErrorCleared();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DiscoverErrorCleared);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DiscoverEvent.errorCleared()';
  }
}

// dart format on
