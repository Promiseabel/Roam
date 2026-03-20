// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'collab_proposal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CollabProposal {
  String get toUserId;
  String get waveId;
  String get where;
  String get when;
  String get format;
  String? get note;

  /// Create a copy of CollabProposal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CollabProposalCopyWith<CollabProposal> get copyWith =>
      _$CollabProposalCopyWithImpl<CollabProposal>(
          this as CollabProposal, _$identity);

  /// Serializes this CollabProposal to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CollabProposal &&
            (identical(other.toUserId, toUserId) ||
                other.toUserId == toUserId) &&
            (identical(other.waveId, waveId) || other.waveId == waveId) &&
            (identical(other.where, where) || other.where == where) &&
            (identical(other.when, when) || other.when == when) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, toUserId, waveId, where, when, format, note);

  @override
  String toString() {
    return 'CollabProposal(toUserId: $toUserId, waveId: $waveId, where: $where, when: $when, format: $format, note: $note)';
  }
}

/// @nodoc
abstract mixin class $CollabProposalCopyWith<$Res> {
  factory $CollabProposalCopyWith(
          CollabProposal value, $Res Function(CollabProposal) _then) =
      _$CollabProposalCopyWithImpl;
  @useResult
  $Res call(
      {String toUserId,
      String waveId,
      String where,
      String when,
      String format,
      String? note});
}

/// @nodoc
class _$CollabProposalCopyWithImpl<$Res>
    implements $CollabProposalCopyWith<$Res> {
  _$CollabProposalCopyWithImpl(this._self, this._then);

  final CollabProposal _self;
  final $Res Function(CollabProposal) _then;

  /// Create a copy of CollabProposal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? toUserId = null,
    Object? waveId = null,
    Object? where = null,
    Object? when = null,
    Object? format = null,
    Object? note = freezed,
  }) {
    return _then(_self.copyWith(
      toUserId: null == toUserId
          ? _self.toUserId
          : toUserId // ignore: cast_nullable_to_non_nullable
              as String,
      waveId: null == waveId
          ? _self.waveId
          : waveId // ignore: cast_nullable_to_non_nullable
              as String,
      where: null == where
          ? _self.where
          : where // ignore: cast_nullable_to_non_nullable
              as String,
      when: null == when
          ? _self.when
          : when // ignore: cast_nullable_to_non_nullable
              as String,
      format: null == format
          ? _self.format
          : format // ignore: cast_nullable_to_non_nullable
              as String,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CollabProposal].
extension CollabProposalPatterns on CollabProposal {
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
    TResult Function(_CollabProposal value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CollabProposal() when $default != null:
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
    TResult Function(_CollabProposal value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollabProposal():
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
    TResult? Function(_CollabProposal value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollabProposal() when $default != null:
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
    TResult Function(String toUserId, String waveId, String where, String when,
            String format, String? note)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CollabProposal() when $default != null:
        return $default(_that.toUserId, _that.waveId, _that.where, _that.when,
            _that.format, _that.note);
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
    TResult Function(String toUserId, String waveId, String where, String when,
            String format, String? note)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollabProposal():
        return $default(_that.toUserId, _that.waveId, _that.where, _that.when,
            _that.format, _that.note);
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
    TResult? Function(String toUserId, String waveId, String where, String when,
            String format, String? note)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollabProposal() when $default != null:
        return $default(_that.toUserId, _that.waveId, _that.where, _that.when,
            _that.format, _that.note);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CollabProposal implements CollabProposal {
  const _CollabProposal(
      {required this.toUserId,
      required this.waveId,
      required this.where,
      required this.when,
      required this.format,
      this.note});
  factory _CollabProposal.fromJson(Map<String, dynamic> json) =>
      _$CollabProposalFromJson(json);

  @override
  final String toUserId;
  @override
  final String waveId;
  @override
  final String where;
  @override
  final String when;
  @override
  final String format;
  @override
  final String? note;

  /// Create a copy of CollabProposal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CollabProposalCopyWith<_CollabProposal> get copyWith =>
      __$CollabProposalCopyWithImpl<_CollabProposal>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CollabProposalToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CollabProposal &&
            (identical(other.toUserId, toUserId) ||
                other.toUserId == toUserId) &&
            (identical(other.waveId, waveId) || other.waveId == waveId) &&
            (identical(other.where, where) || other.where == where) &&
            (identical(other.when, when) || other.when == when) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, toUserId, waveId, where, when, format, note);

  @override
  String toString() {
    return 'CollabProposal(toUserId: $toUserId, waveId: $waveId, where: $where, when: $when, format: $format, note: $note)';
  }
}

/// @nodoc
abstract mixin class _$CollabProposalCopyWith<$Res>
    implements $CollabProposalCopyWith<$Res> {
  factory _$CollabProposalCopyWith(
          _CollabProposal value, $Res Function(_CollabProposal) _then) =
      __$CollabProposalCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String toUserId,
      String waveId,
      String where,
      String when,
      String format,
      String? note});
}

/// @nodoc
class __$CollabProposalCopyWithImpl<$Res>
    implements _$CollabProposalCopyWith<$Res> {
  __$CollabProposalCopyWithImpl(this._self, this._then);

  final _CollabProposal _self;
  final $Res Function(_CollabProposal) _then;

  /// Create a copy of CollabProposal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? toUserId = null,
    Object? waveId = null,
    Object? where = null,
    Object? when = null,
    Object? format = null,
    Object? note = freezed,
  }) {
    return _then(_CollabProposal(
      toUserId: null == toUserId
          ? _self.toUserId
          : toUserId // ignore: cast_nullable_to_non_nullable
              as String,
      waveId: null == waveId
          ? _self.waveId
          : waveId // ignore: cast_nullable_to_non_nullable
              as String,
      where: null == where
          ? _self.where
          : where // ignore: cast_nullable_to_non_nullable
              as String,
      when: null == when
          ? _self.when
          : when // ignore: cast_nullable_to_non_nullable
              as String,
      format: null == format
          ? _self.format
          : format // ignore: cast_nullable_to_non_nullable
              as String,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
