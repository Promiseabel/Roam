// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_settings_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationSettingsModel {
  bool get masterToggle;
  bool get waveReceived;
  bool get waveMutual;
  bool get collabProposed;
  bool get collabConfirmed;
  bool get collabReminder;
  bool get messageReceived;
  bool get eventStartingSoon;

  /// Create a copy of NotificationSettingsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationSettingsModelCopyWith<NotificationSettingsModel> get copyWith =>
      _$NotificationSettingsModelCopyWithImpl<NotificationSettingsModel>(
          this as NotificationSettingsModel, _$identity);

  /// Serializes this NotificationSettingsModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationSettingsModel &&
            (identical(other.masterToggle, masterToggle) ||
                other.masterToggle == masterToggle) &&
            (identical(other.waveReceived, waveReceived) ||
                other.waveReceived == waveReceived) &&
            (identical(other.waveMutual, waveMutual) ||
                other.waveMutual == waveMutual) &&
            (identical(other.collabProposed, collabProposed) ||
                other.collabProposed == collabProposed) &&
            (identical(other.collabConfirmed, collabConfirmed) ||
                other.collabConfirmed == collabConfirmed) &&
            (identical(other.collabReminder, collabReminder) ||
                other.collabReminder == collabReminder) &&
            (identical(other.messageReceived, messageReceived) ||
                other.messageReceived == messageReceived) &&
            (identical(other.eventStartingSoon, eventStartingSoon) ||
                other.eventStartingSoon == eventStartingSoon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      masterToggle,
      waveReceived,
      waveMutual,
      collabProposed,
      collabConfirmed,
      collabReminder,
      messageReceived,
      eventStartingSoon);

  @override
  String toString() {
    return 'NotificationSettingsModel(masterToggle: $masterToggle, waveReceived: $waveReceived, waveMutual: $waveMutual, collabProposed: $collabProposed, collabConfirmed: $collabConfirmed, collabReminder: $collabReminder, messageReceived: $messageReceived, eventStartingSoon: $eventStartingSoon)';
  }
}

/// @nodoc
abstract mixin class $NotificationSettingsModelCopyWith<$Res> {
  factory $NotificationSettingsModelCopyWith(NotificationSettingsModel value,
          $Res Function(NotificationSettingsModel) _then) =
      _$NotificationSettingsModelCopyWithImpl;
  @useResult
  $Res call(
      {bool masterToggle,
      bool waveReceived,
      bool waveMutual,
      bool collabProposed,
      bool collabConfirmed,
      bool collabReminder,
      bool messageReceived,
      bool eventStartingSoon});
}

/// @nodoc
class _$NotificationSettingsModelCopyWithImpl<$Res>
    implements $NotificationSettingsModelCopyWith<$Res> {
  _$NotificationSettingsModelCopyWithImpl(this._self, this._then);

  final NotificationSettingsModel _self;
  final $Res Function(NotificationSettingsModel) _then;

  /// Create a copy of NotificationSettingsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? masterToggle = null,
    Object? waveReceived = null,
    Object? waveMutual = null,
    Object? collabProposed = null,
    Object? collabConfirmed = null,
    Object? collabReminder = null,
    Object? messageReceived = null,
    Object? eventStartingSoon = null,
  }) {
    return _then(_self.copyWith(
      masterToggle: null == masterToggle
          ? _self.masterToggle
          : masterToggle // ignore: cast_nullable_to_non_nullable
              as bool,
      waveReceived: null == waveReceived
          ? _self.waveReceived
          : waveReceived // ignore: cast_nullable_to_non_nullable
              as bool,
      waveMutual: null == waveMutual
          ? _self.waveMutual
          : waveMutual // ignore: cast_nullable_to_non_nullable
              as bool,
      collabProposed: null == collabProposed
          ? _self.collabProposed
          : collabProposed // ignore: cast_nullable_to_non_nullable
              as bool,
      collabConfirmed: null == collabConfirmed
          ? _self.collabConfirmed
          : collabConfirmed // ignore: cast_nullable_to_non_nullable
              as bool,
      collabReminder: null == collabReminder
          ? _self.collabReminder
          : collabReminder // ignore: cast_nullable_to_non_nullable
              as bool,
      messageReceived: null == messageReceived
          ? _self.messageReceived
          : messageReceived // ignore: cast_nullable_to_non_nullable
              as bool,
      eventStartingSoon: null == eventStartingSoon
          ? _self.eventStartingSoon
          : eventStartingSoon // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [NotificationSettingsModel].
extension NotificationSettingsModelPatterns on NotificationSettingsModel {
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
    TResult Function(_NotificationSettingsModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NotificationSettingsModel() when $default != null:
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
    TResult Function(_NotificationSettingsModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationSettingsModel():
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
    TResult? Function(_NotificationSettingsModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationSettingsModel() when $default != null:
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
            bool masterToggle,
            bool waveReceived,
            bool waveMutual,
            bool collabProposed,
            bool collabConfirmed,
            bool collabReminder,
            bool messageReceived,
            bool eventStartingSoon)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NotificationSettingsModel() when $default != null:
        return $default(
            _that.masterToggle,
            _that.waveReceived,
            _that.waveMutual,
            _that.collabProposed,
            _that.collabConfirmed,
            _that.collabReminder,
            _that.messageReceived,
            _that.eventStartingSoon);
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
            bool masterToggle,
            bool waveReceived,
            bool waveMutual,
            bool collabProposed,
            bool collabConfirmed,
            bool collabReminder,
            bool messageReceived,
            bool eventStartingSoon)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationSettingsModel():
        return $default(
            _that.masterToggle,
            _that.waveReceived,
            _that.waveMutual,
            _that.collabProposed,
            _that.collabConfirmed,
            _that.collabReminder,
            _that.messageReceived,
            _that.eventStartingSoon);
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
            bool masterToggle,
            bool waveReceived,
            bool waveMutual,
            bool collabProposed,
            bool collabConfirmed,
            bool collabReminder,
            bool messageReceived,
            bool eventStartingSoon)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationSettingsModel() when $default != null:
        return $default(
            _that.masterToggle,
            _that.waveReceived,
            _that.waveMutual,
            _that.collabProposed,
            _that.collabConfirmed,
            _that.collabReminder,
            _that.messageReceived,
            _that.eventStartingSoon);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _NotificationSettingsModel implements NotificationSettingsModel {
  const _NotificationSettingsModel(
      {this.masterToggle = true,
      this.waveReceived = true,
      this.waveMutual = true,
      this.collabProposed = true,
      this.collabConfirmed = true,
      this.collabReminder = true,
      this.messageReceived = true,
      this.eventStartingSoon = true});
  factory _NotificationSettingsModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationSettingsModelFromJson(json);

  @override
  @JsonKey()
  final bool masterToggle;
  @override
  @JsonKey()
  final bool waveReceived;
  @override
  @JsonKey()
  final bool waveMutual;
  @override
  @JsonKey()
  final bool collabProposed;
  @override
  @JsonKey()
  final bool collabConfirmed;
  @override
  @JsonKey()
  final bool collabReminder;
  @override
  @JsonKey()
  final bool messageReceived;
  @override
  @JsonKey()
  final bool eventStartingSoon;

  /// Create a copy of NotificationSettingsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NotificationSettingsModelCopyWith<_NotificationSettingsModel>
      get copyWith =>
          __$NotificationSettingsModelCopyWithImpl<_NotificationSettingsModel>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$NotificationSettingsModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NotificationSettingsModel &&
            (identical(other.masterToggle, masterToggle) ||
                other.masterToggle == masterToggle) &&
            (identical(other.waveReceived, waveReceived) ||
                other.waveReceived == waveReceived) &&
            (identical(other.waveMutual, waveMutual) ||
                other.waveMutual == waveMutual) &&
            (identical(other.collabProposed, collabProposed) ||
                other.collabProposed == collabProposed) &&
            (identical(other.collabConfirmed, collabConfirmed) ||
                other.collabConfirmed == collabConfirmed) &&
            (identical(other.collabReminder, collabReminder) ||
                other.collabReminder == collabReminder) &&
            (identical(other.messageReceived, messageReceived) ||
                other.messageReceived == messageReceived) &&
            (identical(other.eventStartingSoon, eventStartingSoon) ||
                other.eventStartingSoon == eventStartingSoon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      masterToggle,
      waveReceived,
      waveMutual,
      collabProposed,
      collabConfirmed,
      collabReminder,
      messageReceived,
      eventStartingSoon);

  @override
  String toString() {
    return 'NotificationSettingsModel(masterToggle: $masterToggle, waveReceived: $waveReceived, waveMutual: $waveMutual, collabProposed: $collabProposed, collabConfirmed: $collabConfirmed, collabReminder: $collabReminder, messageReceived: $messageReceived, eventStartingSoon: $eventStartingSoon)';
  }
}

/// @nodoc
abstract mixin class _$NotificationSettingsModelCopyWith<$Res>
    implements $NotificationSettingsModelCopyWith<$Res> {
  factory _$NotificationSettingsModelCopyWith(_NotificationSettingsModel value,
          $Res Function(_NotificationSettingsModel) _then) =
      __$NotificationSettingsModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool masterToggle,
      bool waveReceived,
      bool waveMutual,
      bool collabProposed,
      bool collabConfirmed,
      bool collabReminder,
      bool messageReceived,
      bool eventStartingSoon});
}

/// @nodoc
class __$NotificationSettingsModelCopyWithImpl<$Res>
    implements _$NotificationSettingsModelCopyWith<$Res> {
  __$NotificationSettingsModelCopyWithImpl(this._self, this._then);

  final _NotificationSettingsModel _self;
  final $Res Function(_NotificationSettingsModel) _then;

  /// Create a copy of NotificationSettingsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? masterToggle = null,
    Object? waveReceived = null,
    Object? waveMutual = null,
    Object? collabProposed = null,
    Object? collabConfirmed = null,
    Object? collabReminder = null,
    Object? messageReceived = null,
    Object? eventStartingSoon = null,
  }) {
    return _then(_NotificationSettingsModel(
      masterToggle: null == masterToggle
          ? _self.masterToggle
          : masterToggle // ignore: cast_nullable_to_non_nullable
              as bool,
      waveReceived: null == waveReceived
          ? _self.waveReceived
          : waveReceived // ignore: cast_nullable_to_non_nullable
              as bool,
      waveMutual: null == waveMutual
          ? _self.waveMutual
          : waveMutual // ignore: cast_nullable_to_non_nullable
              as bool,
      collabProposed: null == collabProposed
          ? _self.collabProposed
          : collabProposed // ignore: cast_nullable_to_non_nullable
              as bool,
      collabConfirmed: null == collabConfirmed
          ? _self.collabConfirmed
          : collabConfirmed // ignore: cast_nullable_to_non_nullable
              as bool,
      collabReminder: null == collabReminder
          ? _self.collabReminder
          : collabReminder // ignore: cast_nullable_to_non_nullable
              as bool,
      messageReceived: null == messageReceived
          ? _self.messageReceived
          : messageReceived // ignore: cast_nullable_to_non_nullable
              as bool,
      eventStartingSoon: null == eventStartingSoon
          ? _self.eventStartingSoon
          : eventStartingSoon // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
