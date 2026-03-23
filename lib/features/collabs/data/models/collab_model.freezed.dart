// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'collab_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CollabModel {
  String get id;
  List<String> get userIds;
  String get proposerId;
  String get waveId;
  String get where;
  String get when;
  String get format;
  String get status;
  String get proposerName;
  String get recipientName;
  String get chatId;
  DateTime get createdAt;
  DateTime get updatedAt;
  String? get note;
  String? get proposerPhotoUrl;
  String? get recipientPhotoUrl;
  String get origin;
  String? get parentCollabId;
  String? get lastMessageText;
  DateTime? get lastMessageAt;
  DateTime? get confirmedAt;
  DateTime? get inactiveAt;
  DateTime? get expiresAt;
  DateTime? get deletedAt;

  /// Create a copy of CollabModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CollabModelCopyWith<CollabModel> get copyWith =>
      _$CollabModelCopyWithImpl<CollabModel>(this as CollabModel, _$identity);

  /// Serializes this CollabModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CollabModel &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.userIds, userIds) &&
            (identical(other.proposerId, proposerId) ||
                other.proposerId == proposerId) &&
            (identical(other.waveId, waveId) || other.waveId == waveId) &&
            (identical(other.where, where) || other.where == where) &&
            (identical(other.when, when) || other.when == when) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.proposerName, proposerName) ||
                other.proposerName == proposerName) &&
            (identical(other.recipientName, recipientName) ||
                other.recipientName == recipientName) &&
            (identical(other.chatId, chatId) || other.chatId == chatId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.proposerPhotoUrl, proposerPhotoUrl) ||
                other.proposerPhotoUrl == proposerPhotoUrl) &&
            (identical(other.recipientPhotoUrl, recipientPhotoUrl) ||
                other.recipientPhotoUrl == recipientPhotoUrl) &&
            (identical(other.origin, origin) || other.origin == origin) &&
            (identical(other.parentCollabId, parentCollabId) ||
                other.parentCollabId == parentCollabId) &&
            (identical(other.lastMessageText, lastMessageText) ||
                other.lastMessageText == lastMessageText) &&
            (identical(other.lastMessageAt, lastMessageAt) ||
                other.lastMessageAt == lastMessageAt) &&
            (identical(other.confirmedAt, confirmedAt) ||
                other.confirmedAt == confirmedAt) &&
            (identical(other.inactiveAt, inactiveAt) ||
                other.inactiveAt == inactiveAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        const DeepCollectionEquality().hash(userIds),
        proposerId,
        waveId,
        where,
        when,
        format,
        status,
        proposerName,
        recipientName,
        chatId,
        createdAt,
        updatedAt,
        note,
        proposerPhotoUrl,
        recipientPhotoUrl,
        origin,
        parentCollabId,
        lastMessageText,
        lastMessageAt,
        confirmedAt,
        inactiveAt,
        expiresAt,
        deletedAt
      ]);

  @override
  String toString() {
    return 'CollabModel(id: $id, userIds: $userIds, proposerId: $proposerId, waveId: $waveId, where: $where, when: $when, format: $format, status: $status, proposerName: $proposerName, recipientName: $recipientName, chatId: $chatId, createdAt: $createdAt, updatedAt: $updatedAt, note: $note, proposerPhotoUrl: $proposerPhotoUrl, recipientPhotoUrl: $recipientPhotoUrl, origin: $origin, parentCollabId: $parentCollabId, lastMessageText: $lastMessageText, lastMessageAt: $lastMessageAt, confirmedAt: $confirmedAt, inactiveAt: $inactiveAt, expiresAt: $expiresAt, deletedAt: $deletedAt)';
  }
}

/// @nodoc
abstract mixin class $CollabModelCopyWith<$Res> {
  factory $CollabModelCopyWith(
          CollabModel value, $Res Function(CollabModel) _then) =
      _$CollabModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      List<String> userIds,
      String proposerId,
      String waveId,
      String where,
      String when,
      String format,
      String status,
      String proposerName,
      String recipientName,
      String chatId,
      DateTime createdAt,
      DateTime updatedAt,
      String? note,
      String? proposerPhotoUrl,
      String? recipientPhotoUrl,
      String origin,
      String? parentCollabId,
      String? lastMessageText,
      DateTime? lastMessageAt,
      DateTime? confirmedAt,
      DateTime? inactiveAt,
      DateTime? expiresAt,
      DateTime? deletedAt});
}

/// @nodoc
class _$CollabModelCopyWithImpl<$Res> implements $CollabModelCopyWith<$Res> {
  _$CollabModelCopyWithImpl(this._self, this._then);

  final CollabModel _self;
  final $Res Function(CollabModel) _then;

  /// Create a copy of CollabModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userIds = null,
    Object? proposerId = null,
    Object? waveId = null,
    Object? where = null,
    Object? when = null,
    Object? format = null,
    Object? status = null,
    Object? proposerName = null,
    Object? recipientName = null,
    Object? chatId = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? note = freezed,
    Object? proposerPhotoUrl = freezed,
    Object? recipientPhotoUrl = freezed,
    Object? origin = null,
    Object? parentCollabId = freezed,
    Object? lastMessageText = freezed,
    Object? lastMessageAt = freezed,
    Object? confirmedAt = freezed,
    Object? inactiveAt = freezed,
    Object? expiresAt = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userIds: null == userIds
          ? _self.userIds
          : userIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      proposerId: null == proposerId
          ? _self.proposerId
          : proposerId // ignore: cast_nullable_to_non_nullable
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
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      proposerName: null == proposerName
          ? _self.proposerName
          : proposerName // ignore: cast_nullable_to_non_nullable
              as String,
      recipientName: null == recipientName
          ? _self.recipientName
          : recipientName // ignore: cast_nullable_to_non_nullable
              as String,
      chatId: null == chatId
          ? _self.chatId
          : chatId // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      proposerPhotoUrl: freezed == proposerPhotoUrl
          ? _self.proposerPhotoUrl
          : proposerPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      recipientPhotoUrl: freezed == recipientPhotoUrl
          ? _self.recipientPhotoUrl
          : recipientPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      origin: null == origin
          ? _self.origin
          : origin // ignore: cast_nullable_to_non_nullable
              as String,
      parentCollabId: freezed == parentCollabId
          ? _self.parentCollabId
          : parentCollabId // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessageText: freezed == lastMessageText
          ? _self.lastMessageText
          : lastMessageText // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessageAt: freezed == lastMessageAt
          ? _self.lastMessageAt
          : lastMessageAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      confirmedAt: freezed == confirmedAt
          ? _self.confirmedAt
          : confirmedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      inactiveAt: freezed == inactiveAt
          ? _self.inactiveAt
          : inactiveAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      expiresAt: freezed == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deletedAt: freezed == deletedAt
          ? _self.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CollabModel].
extension CollabModelPatterns on CollabModel {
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
    TResult Function(_CollabModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CollabModel() when $default != null:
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
    TResult Function(_CollabModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollabModel():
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
    TResult? Function(_CollabModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollabModel() when $default != null:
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
            List<String> userIds,
            String proposerId,
            String waveId,
            String where,
            String when,
            String format,
            String status,
            String proposerName,
            String recipientName,
            String chatId,
            DateTime createdAt,
            DateTime updatedAt,
            String? note,
            String? proposerPhotoUrl,
            String? recipientPhotoUrl,
            String origin,
            String? parentCollabId,
            String? lastMessageText,
            DateTime? lastMessageAt,
            DateTime? confirmedAt,
            DateTime? inactiveAt,
            DateTime? expiresAt,
            DateTime? deletedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CollabModel() when $default != null:
        return $default(
            _that.id,
            _that.userIds,
            _that.proposerId,
            _that.waveId,
            _that.where,
            _that.when,
            _that.format,
            _that.status,
            _that.proposerName,
            _that.recipientName,
            _that.chatId,
            _that.createdAt,
            _that.updatedAt,
            _that.note,
            _that.proposerPhotoUrl,
            _that.recipientPhotoUrl,
            _that.origin,
            _that.parentCollabId,
            _that.lastMessageText,
            _that.lastMessageAt,
            _that.confirmedAt,
            _that.inactiveAt,
            _that.expiresAt,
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
            List<String> userIds,
            String proposerId,
            String waveId,
            String where,
            String when,
            String format,
            String status,
            String proposerName,
            String recipientName,
            String chatId,
            DateTime createdAt,
            DateTime updatedAt,
            String? note,
            String? proposerPhotoUrl,
            String? recipientPhotoUrl,
            String origin,
            String? parentCollabId,
            String? lastMessageText,
            DateTime? lastMessageAt,
            DateTime? confirmedAt,
            DateTime? inactiveAt,
            DateTime? expiresAt,
            DateTime? deletedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollabModel():
        return $default(
            _that.id,
            _that.userIds,
            _that.proposerId,
            _that.waveId,
            _that.where,
            _that.when,
            _that.format,
            _that.status,
            _that.proposerName,
            _that.recipientName,
            _that.chatId,
            _that.createdAt,
            _that.updatedAt,
            _that.note,
            _that.proposerPhotoUrl,
            _that.recipientPhotoUrl,
            _that.origin,
            _that.parentCollabId,
            _that.lastMessageText,
            _that.lastMessageAt,
            _that.confirmedAt,
            _that.inactiveAt,
            _that.expiresAt,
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
            List<String> userIds,
            String proposerId,
            String waveId,
            String where,
            String when,
            String format,
            String status,
            String proposerName,
            String recipientName,
            String chatId,
            DateTime createdAt,
            DateTime updatedAt,
            String? note,
            String? proposerPhotoUrl,
            String? recipientPhotoUrl,
            String origin,
            String? parentCollabId,
            String? lastMessageText,
            DateTime? lastMessageAt,
            DateTime? confirmedAt,
            DateTime? inactiveAt,
            DateTime? expiresAt,
            DateTime? deletedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollabModel() when $default != null:
        return $default(
            _that.id,
            _that.userIds,
            _that.proposerId,
            _that.waveId,
            _that.where,
            _that.when,
            _that.format,
            _that.status,
            _that.proposerName,
            _that.recipientName,
            _that.chatId,
            _that.createdAt,
            _that.updatedAt,
            _that.note,
            _that.proposerPhotoUrl,
            _that.recipientPhotoUrl,
            _that.origin,
            _that.parentCollabId,
            _that.lastMessageText,
            _that.lastMessageAt,
            _that.confirmedAt,
            _that.inactiveAt,
            _that.expiresAt,
            _that.deletedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CollabModel implements CollabModel {
  const _CollabModel(
      {required this.id,
      required final List<String> userIds,
      required this.proposerId,
      required this.waveId,
      required this.where,
      required this.when,
      required this.format,
      required this.status,
      required this.proposerName,
      required this.recipientName,
      required this.chatId,
      required this.createdAt,
      required this.updatedAt,
      this.note,
      this.proposerPhotoUrl,
      this.recipientPhotoUrl,
      this.origin = 'planned',
      this.parentCollabId,
      this.lastMessageText,
      this.lastMessageAt,
      this.confirmedAt,
      this.inactiveAt,
      this.expiresAt,
      this.deletedAt})
      : _userIds = userIds;
  factory _CollabModel.fromJson(Map<String, dynamic> json) =>
      _$CollabModelFromJson(json);

  @override
  final String id;
  final List<String> _userIds;
  @override
  List<String> get userIds {
    if (_userIds is EqualUnmodifiableListView) return _userIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_userIds);
  }

  @override
  final String proposerId;
  @override
  final String waveId;
  @override
  final String where;
  @override
  final String when;
  @override
  final String format;
  @override
  final String status;
  @override
  final String proposerName;
  @override
  final String recipientName;
  @override
  final String chatId;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final String? note;
  @override
  final String? proposerPhotoUrl;
  @override
  final String? recipientPhotoUrl;
  @override
  @JsonKey()
  final String origin;
  @override
  final String? parentCollabId;
  @override
  final String? lastMessageText;
  @override
  final DateTime? lastMessageAt;
  @override
  final DateTime? confirmedAt;
  @override
  final DateTime? inactiveAt;
  @override
  final DateTime? expiresAt;
  @override
  final DateTime? deletedAt;

  /// Create a copy of CollabModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CollabModelCopyWith<_CollabModel> get copyWith =>
      __$CollabModelCopyWithImpl<_CollabModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CollabModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CollabModel &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other._userIds, _userIds) &&
            (identical(other.proposerId, proposerId) ||
                other.proposerId == proposerId) &&
            (identical(other.waveId, waveId) || other.waveId == waveId) &&
            (identical(other.where, where) || other.where == where) &&
            (identical(other.when, when) || other.when == when) &&
            (identical(other.format, format) || other.format == format) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.proposerName, proposerName) ||
                other.proposerName == proposerName) &&
            (identical(other.recipientName, recipientName) ||
                other.recipientName == recipientName) &&
            (identical(other.chatId, chatId) || other.chatId == chatId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.proposerPhotoUrl, proposerPhotoUrl) ||
                other.proposerPhotoUrl == proposerPhotoUrl) &&
            (identical(other.recipientPhotoUrl, recipientPhotoUrl) ||
                other.recipientPhotoUrl == recipientPhotoUrl) &&
            (identical(other.origin, origin) || other.origin == origin) &&
            (identical(other.parentCollabId, parentCollabId) ||
                other.parentCollabId == parentCollabId) &&
            (identical(other.lastMessageText, lastMessageText) ||
                other.lastMessageText == lastMessageText) &&
            (identical(other.lastMessageAt, lastMessageAt) ||
                other.lastMessageAt == lastMessageAt) &&
            (identical(other.confirmedAt, confirmedAt) ||
                other.confirmedAt == confirmedAt) &&
            (identical(other.inactiveAt, inactiveAt) ||
                other.inactiveAt == inactiveAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        const DeepCollectionEquality().hash(_userIds),
        proposerId,
        waveId,
        where,
        when,
        format,
        status,
        proposerName,
        recipientName,
        chatId,
        createdAt,
        updatedAt,
        note,
        proposerPhotoUrl,
        recipientPhotoUrl,
        origin,
        parentCollabId,
        lastMessageText,
        lastMessageAt,
        confirmedAt,
        inactiveAt,
        expiresAt,
        deletedAt
      ]);

  @override
  String toString() {
    return 'CollabModel(id: $id, userIds: $userIds, proposerId: $proposerId, waveId: $waveId, where: $where, when: $when, format: $format, status: $status, proposerName: $proposerName, recipientName: $recipientName, chatId: $chatId, createdAt: $createdAt, updatedAt: $updatedAt, note: $note, proposerPhotoUrl: $proposerPhotoUrl, recipientPhotoUrl: $recipientPhotoUrl, origin: $origin, parentCollabId: $parentCollabId, lastMessageText: $lastMessageText, lastMessageAt: $lastMessageAt, confirmedAt: $confirmedAt, inactiveAt: $inactiveAt, expiresAt: $expiresAt, deletedAt: $deletedAt)';
  }
}

/// @nodoc
abstract mixin class _$CollabModelCopyWith<$Res>
    implements $CollabModelCopyWith<$Res> {
  factory _$CollabModelCopyWith(
          _CollabModel value, $Res Function(_CollabModel) _then) =
      __$CollabModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      List<String> userIds,
      String proposerId,
      String waveId,
      String where,
      String when,
      String format,
      String status,
      String proposerName,
      String recipientName,
      String chatId,
      DateTime createdAt,
      DateTime updatedAt,
      String? note,
      String? proposerPhotoUrl,
      String? recipientPhotoUrl,
      String origin,
      String? parentCollabId,
      String? lastMessageText,
      DateTime? lastMessageAt,
      DateTime? confirmedAt,
      DateTime? inactiveAt,
      DateTime? expiresAt,
      DateTime? deletedAt});
}

/// @nodoc
class __$CollabModelCopyWithImpl<$Res> implements _$CollabModelCopyWith<$Res> {
  __$CollabModelCopyWithImpl(this._self, this._then);

  final _CollabModel _self;
  final $Res Function(_CollabModel) _then;

  /// Create a copy of CollabModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userIds = null,
    Object? proposerId = null,
    Object? waveId = null,
    Object? where = null,
    Object? when = null,
    Object? format = null,
    Object? status = null,
    Object? proposerName = null,
    Object? recipientName = null,
    Object? chatId = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? note = freezed,
    Object? proposerPhotoUrl = freezed,
    Object? recipientPhotoUrl = freezed,
    Object? origin = null,
    Object? parentCollabId = freezed,
    Object? lastMessageText = freezed,
    Object? lastMessageAt = freezed,
    Object? confirmedAt = freezed,
    Object? inactiveAt = freezed,
    Object? expiresAt = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(_CollabModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userIds: null == userIds
          ? _self._userIds
          : userIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      proposerId: null == proposerId
          ? _self.proposerId
          : proposerId // ignore: cast_nullable_to_non_nullable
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
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      proposerName: null == proposerName
          ? _self.proposerName
          : proposerName // ignore: cast_nullable_to_non_nullable
              as String,
      recipientName: null == recipientName
          ? _self.recipientName
          : recipientName // ignore: cast_nullable_to_non_nullable
              as String,
      chatId: null == chatId
          ? _self.chatId
          : chatId // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      proposerPhotoUrl: freezed == proposerPhotoUrl
          ? _self.proposerPhotoUrl
          : proposerPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      recipientPhotoUrl: freezed == recipientPhotoUrl
          ? _self.recipientPhotoUrl
          : recipientPhotoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      origin: null == origin
          ? _self.origin
          : origin // ignore: cast_nullable_to_non_nullable
              as String,
      parentCollabId: freezed == parentCollabId
          ? _self.parentCollabId
          : parentCollabId // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessageText: freezed == lastMessageText
          ? _self.lastMessageText
          : lastMessageText // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessageAt: freezed == lastMessageAt
          ? _self.lastMessageAt
          : lastMessageAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      confirmedAt: freezed == confirmedAt
          ? _self.confirmedAt
          : confirmedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      inactiveAt: freezed == inactiveAt
          ? _self.inactiveAt
          : inactiveAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      expiresAt: freezed == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deletedAt: freezed == deletedAt
          ? _self.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
