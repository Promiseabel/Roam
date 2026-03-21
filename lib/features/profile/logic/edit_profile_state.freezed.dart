// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EditProfileState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is EditProfileState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'EditProfileState()';
  }
}

/// @nodoc
class $EditProfileStateCopyWith<$Res> {
  $EditProfileStateCopyWith(
      EditProfileState _, $Res Function(EditProfileState) __);
}

/// Adds pattern-matching-related methods to [EditProfileState].
extension EditProfileStatePatterns on EditProfileState {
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
    TResult Function(EditProfileInitial value)? initial,
    TResult Function(_Saving value)? saving,
    TResult Function(_Saved value)? saved,
    TResult Function(_EditError value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case EditProfileInitial() when initial != null:
        return initial(_that);
      case _Saving() when saving != null:
        return saving(_that);
      case _Saved() when saved != null:
        return saved(_that);
      case _EditError() when error != null:
        return error(_that);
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
    required TResult Function(EditProfileInitial value) initial,
    required TResult Function(_Saving value) saving,
    required TResult Function(_Saved value) saved,
    required TResult Function(_EditError value) error,
  }) {
    final _that = this;
    switch (_that) {
      case EditProfileInitial():
        return initial(_that);
      case _Saving():
        return saving(_that);
      case _Saved():
        return saved(_that);
      case _EditError():
        return error(_that);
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
    TResult? Function(EditProfileInitial value)? initial,
    TResult? Function(_Saving value)? saving,
    TResult? Function(_Saved value)? saved,
    TResult? Function(_EditError value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case EditProfileInitial() when initial != null:
        return initial(_that);
      case _Saving() when saving != null:
        return saving(_that);
      case _Saved() when saved != null:
        return saved(_that);
      case _EditError() when error != null:
        return error(_that);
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
    TResult Function(
            UserModel profile,
            String? editedName,
            @JsonKey(includeFromJson: false, includeToJson: false)
            File? photoFile,
            String? bannerUrl,
            @JsonKey(includeFromJson: false, includeToJson: false)
            File? bannerFile,
            List<String> selectedVibes,
            bool hasChanges)?
        initial,
    TResult Function()? saving,
    TResult Function()? saved,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case EditProfileInitial() when initial != null:
        return initial(
            _that.profile,
            _that.editedName,
            _that.photoFile,
            _that.bannerUrl,
            _that.bannerFile,
            _that.selectedVibes,
            _that.hasChanges);
      case _Saving() when saving != null:
        return saving();
      case _Saved() when saved != null:
        return saved();
      case _EditError() when error != null:
        return error(_that.message);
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
    required TResult Function(
            UserModel profile,
            String? editedName,
            @JsonKey(includeFromJson: false, includeToJson: false)
            File? photoFile,
            String? bannerUrl,
            @JsonKey(includeFromJson: false, includeToJson: false)
            File? bannerFile,
            List<String> selectedVibes,
            bool hasChanges)
        initial,
    required TResult Function() saving,
    required TResult Function() saved,
    required TResult Function(String message) error,
  }) {
    final _that = this;
    switch (_that) {
      case EditProfileInitial():
        return initial(
            _that.profile,
            _that.editedName,
            _that.photoFile,
            _that.bannerUrl,
            _that.bannerFile,
            _that.selectedVibes,
            _that.hasChanges);
      case _Saving():
        return saving();
      case _Saved():
        return saved();
      case _EditError():
        return error(_that.message);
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
    TResult? Function(
            UserModel profile,
            String? editedName,
            @JsonKey(includeFromJson: false, includeToJson: false)
            File? photoFile,
            String? bannerUrl,
            @JsonKey(includeFromJson: false, includeToJson: false)
            File? bannerFile,
            List<String> selectedVibes,
            bool hasChanges)?
        initial,
    TResult? Function()? saving,
    TResult? Function()? saved,
    TResult? Function(String message)? error,
  }) {
    final _that = this;
    switch (_that) {
      case EditProfileInitial() when initial != null:
        return initial(
            _that.profile,
            _that.editedName,
            _that.photoFile,
            _that.bannerUrl,
            _that.bannerFile,
            _that.selectedVibes,
            _that.hasChanges);
      case _Saving() when saving != null:
        return saving();
      case _Saved() when saved != null:
        return saved();
      case _EditError() when error != null:
        return error(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class EditProfileInitial implements EditProfileState {
  const EditProfileInitial(
      {required this.profile,
      this.editedName,
      @JsonKey(includeFromJson: false, includeToJson: false) this.photoFile,
      this.bannerUrl,
      @JsonKey(includeFromJson: false, includeToJson: false) this.bannerFile,
      final List<String> selectedVibes = const [],
      this.hasChanges = false})
      : _selectedVibes = selectedVibes;

  final UserModel profile;
  final String? editedName;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final File? photoFile;
  final String? bannerUrl;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final File? bannerFile;
  final List<String> _selectedVibes;
  @JsonKey()
  List<String> get selectedVibes {
    if (_selectedVibes is EqualUnmodifiableListView) return _selectedVibes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_selectedVibes);
  }

  @JsonKey()
  final bool hasChanges;

  /// Create a copy of EditProfileState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EditProfileInitialCopyWith<EditProfileInitial> get copyWith =>
      _$EditProfileInitialCopyWithImpl<EditProfileInitial>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EditProfileInitial &&
            (identical(other.profile, profile) || other.profile == profile) &&
            (identical(other.editedName, editedName) ||
                other.editedName == editedName) &&
            (identical(other.photoFile, photoFile) ||
                other.photoFile == photoFile) &&
            (identical(other.bannerUrl, bannerUrl) ||
                other.bannerUrl == bannerUrl) &&
            (identical(other.bannerFile, bannerFile) ||
                other.bannerFile == bannerFile) &&
            const DeepCollectionEquality()
                .equals(other._selectedVibes, _selectedVibes) &&
            (identical(other.hasChanges, hasChanges) ||
                other.hasChanges == hasChanges));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      profile,
      editedName,
      photoFile,
      bannerUrl,
      bannerFile,
      const DeepCollectionEquality().hash(_selectedVibes),
      hasChanges);

  @override
  String toString() {
    return 'EditProfileState.initial(profile: $profile, editedName: $editedName, photoFile: $photoFile, bannerUrl: $bannerUrl, bannerFile: $bannerFile, selectedVibes: $selectedVibes, hasChanges: $hasChanges)';
  }
}

/// @nodoc
abstract mixin class $EditProfileInitialCopyWith<$Res>
    implements $EditProfileStateCopyWith<$Res> {
  factory $EditProfileInitialCopyWith(
          EditProfileInitial value, $Res Function(EditProfileInitial) _then) =
      _$EditProfileInitialCopyWithImpl;
  @useResult
  $Res call(
      {UserModel profile,
      String? editedName,
      @JsonKey(includeFromJson: false, includeToJson: false) File? photoFile,
      String? bannerUrl,
      @JsonKey(includeFromJson: false, includeToJson: false) File? bannerFile,
      List<String> selectedVibes,
      bool hasChanges});

  $UserModelCopyWith<$Res> get profile;
}

/// @nodoc
class _$EditProfileInitialCopyWithImpl<$Res>
    implements $EditProfileInitialCopyWith<$Res> {
  _$EditProfileInitialCopyWithImpl(this._self, this._then);

  final EditProfileInitial _self;
  final $Res Function(EditProfileInitial) _then;

  /// Create a copy of EditProfileState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? profile = null,
    Object? editedName = freezed,
    Object? photoFile = freezed,
    Object? bannerUrl = freezed,
    Object? bannerFile = freezed,
    Object? selectedVibes = null,
    Object? hasChanges = null,
  }) {
    return _then(EditProfileInitial(
      profile: null == profile
          ? _self.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as UserModel,
      editedName: freezed == editedName
          ? _self.editedName
          : editedName // ignore: cast_nullable_to_non_nullable
              as String?,
      photoFile: freezed == photoFile
          ? _self.photoFile
          : photoFile // ignore: cast_nullable_to_non_nullable
              as File?,
      bannerUrl: freezed == bannerUrl
          ? _self.bannerUrl
          : bannerUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      bannerFile: freezed == bannerFile
          ? _self.bannerFile
          : bannerFile // ignore: cast_nullable_to_non_nullable
              as File?,
      selectedVibes: null == selectedVibes
          ? _self._selectedVibes
          : selectedVibes // ignore: cast_nullable_to_non_nullable
              as List<String>,
      hasChanges: null == hasChanges
          ? _self.hasChanges
          : hasChanges // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of EditProfileState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res> get profile {
    return $UserModelCopyWith<$Res>(_self.profile, (value) {
      return _then(_self.copyWith(profile: value));
    });
  }
}

/// @nodoc

class _Saving implements EditProfileState {
  const _Saving();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Saving);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'EditProfileState.saving()';
  }
}

/// @nodoc

class _Saved implements EditProfileState {
  const _Saved();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Saved);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'EditProfileState.saved()';
  }
}

/// @nodoc

class _EditError implements EditProfileState {
  const _EditError(this.message);

  final String message;

  /// Create a copy of EditProfileState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EditErrorCopyWith<_EditError> get copyWith =>
      __$EditErrorCopyWithImpl<_EditError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EditError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'EditProfileState.error(message: $message)';
  }
}

/// @nodoc
abstract mixin class _$EditErrorCopyWith<$Res>
    implements $EditProfileStateCopyWith<$Res> {
  factory _$EditErrorCopyWith(
          _EditError value, $Res Function(_EditError) _then) =
      __$EditErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$EditErrorCopyWithImpl<$Res> implements _$EditErrorCopyWith<$Res> {
  __$EditErrorCopyWithImpl(this._self, this._then);

  final _EditError _self;
  final $Res Function(_EditError) _then;

  /// Create a copy of EditProfileState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(_EditError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
