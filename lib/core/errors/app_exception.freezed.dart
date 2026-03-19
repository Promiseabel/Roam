// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_exception.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppException {
  String? get message;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AppExceptionCopyWith<AppException> get copyWith =>
      _$AppExceptionCopyWithImpl<AppException>(
          this as AppException, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppException &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AppException(message: $message)';
  }
}

/// @nodoc
abstract mixin class $AppExceptionCopyWith<$Res> {
  factory $AppExceptionCopyWith(
          AppException value, $Res Function(AppException) _then) =
      _$AppExceptionCopyWithImpl;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$AppExceptionCopyWithImpl<$Res> implements $AppExceptionCopyWith<$Res> {
  _$AppExceptionCopyWithImpl(this._self, this._then);

  final AppException _self;
  final $Res Function(AppException) _then;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_self.copyWith(
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [AppException].
extension AppExceptionPatterns on AppException {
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
    TResult Function(NetworkException value)? network,
    TResult Function(AuthException value)? auth,
    TResult Function(NotFoundException value)? notFound,
    TResult Function(PermissionException value)? permission,
    TResult Function(ValidationException value)? validation,
    TResult Function(ServerException value)? server,
    TResult Function(LocationException value)? location,
    TResult Function(CacheException value)? cache,
    TResult Function(UnknownException value)? unknown,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case NetworkException() when network != null:
        return network(_that);
      case AuthException() when auth != null:
        return auth(_that);
      case NotFoundException() when notFound != null:
        return notFound(_that);
      case PermissionException() when permission != null:
        return permission(_that);
      case ValidationException() when validation != null:
        return validation(_that);
      case ServerException() when server != null:
        return server(_that);
      case LocationException() when location != null:
        return location(_that);
      case CacheException() when cache != null:
        return cache(_that);
      case UnknownException() when unknown != null:
        return unknown(_that);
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
    required TResult Function(NetworkException value) network,
    required TResult Function(AuthException value) auth,
    required TResult Function(NotFoundException value) notFound,
    required TResult Function(PermissionException value) permission,
    required TResult Function(ValidationException value) validation,
    required TResult Function(ServerException value) server,
    required TResult Function(LocationException value) location,
    required TResult Function(CacheException value) cache,
    required TResult Function(UnknownException value) unknown,
  }) {
    final _that = this;
    switch (_that) {
      case NetworkException():
        return network(_that);
      case AuthException():
        return auth(_that);
      case NotFoundException():
        return notFound(_that);
      case PermissionException():
        return permission(_that);
      case ValidationException():
        return validation(_that);
      case ServerException():
        return server(_that);
      case LocationException():
        return location(_that);
      case CacheException():
        return cache(_that);
      case UnknownException():
        return unknown(_that);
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
    TResult? Function(NetworkException value)? network,
    TResult? Function(AuthException value)? auth,
    TResult? Function(NotFoundException value)? notFound,
    TResult? Function(PermissionException value)? permission,
    TResult? Function(ValidationException value)? validation,
    TResult? Function(ServerException value)? server,
    TResult? Function(LocationException value)? location,
    TResult? Function(CacheException value)? cache,
    TResult? Function(UnknownException value)? unknown,
  }) {
    final _that = this;
    switch (_that) {
      case NetworkException() when network != null:
        return network(_that);
      case AuthException() when auth != null:
        return auth(_that);
      case NotFoundException() when notFound != null:
        return notFound(_that);
      case PermissionException() when permission != null:
        return permission(_that);
      case ValidationException() when validation != null:
        return validation(_that);
      case ServerException() when server != null:
        return server(_that);
      case LocationException() when location != null:
        return location(_that);
      case CacheException() when cache != null:
        return cache(_that);
      case UnknownException() when unknown != null:
        return unknown(_that);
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
    TResult Function(String? message)? network,
    TResult Function(String? message)? auth,
    TResult Function(String? message)? notFound,
    TResult Function(String? message)? permission,
    TResult Function(String? message)? validation,
    TResult Function(String? message)? server,
    TResult Function(String? message)? location,
    TResult Function(String? message)? cache,
    TResult Function(String? message, Object? cause)? unknown,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case NetworkException() when network != null:
        return network(_that.message);
      case AuthException() when auth != null:
        return auth(_that.message);
      case NotFoundException() when notFound != null:
        return notFound(_that.message);
      case PermissionException() when permission != null:
        return permission(_that.message);
      case ValidationException() when validation != null:
        return validation(_that.message);
      case ServerException() when server != null:
        return server(_that.message);
      case LocationException() when location != null:
        return location(_that.message);
      case CacheException() when cache != null:
        return cache(_that.message);
      case UnknownException() when unknown != null:
        return unknown(_that.message, _that.cause);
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
    required TResult Function(String? message) network,
    required TResult Function(String? message) auth,
    required TResult Function(String? message) notFound,
    required TResult Function(String? message) permission,
    required TResult Function(String? message) validation,
    required TResult Function(String? message) server,
    required TResult Function(String? message) location,
    required TResult Function(String? message) cache,
    required TResult Function(String? message, Object? cause) unknown,
  }) {
    final _that = this;
    switch (_that) {
      case NetworkException():
        return network(_that.message);
      case AuthException():
        return auth(_that.message);
      case NotFoundException():
        return notFound(_that.message);
      case PermissionException():
        return permission(_that.message);
      case ValidationException():
        return validation(_that.message);
      case ServerException():
        return server(_that.message);
      case LocationException():
        return location(_that.message);
      case CacheException():
        return cache(_that.message);
      case UnknownException():
        return unknown(_that.message, _that.cause);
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
    TResult? Function(String? message)? network,
    TResult? Function(String? message)? auth,
    TResult? Function(String? message)? notFound,
    TResult? Function(String? message)? permission,
    TResult? Function(String? message)? validation,
    TResult? Function(String? message)? server,
    TResult? Function(String? message)? location,
    TResult? Function(String? message)? cache,
    TResult? Function(String? message, Object? cause)? unknown,
  }) {
    final _that = this;
    switch (_that) {
      case NetworkException() when network != null:
        return network(_that.message);
      case AuthException() when auth != null:
        return auth(_that.message);
      case NotFoundException() when notFound != null:
        return notFound(_that.message);
      case PermissionException() when permission != null:
        return permission(_that.message);
      case ValidationException() when validation != null:
        return validation(_that.message);
      case ServerException() when server != null:
        return server(_that.message);
      case LocationException() when location != null:
        return location(_that.message);
      case CacheException() when cache != null:
        return cache(_that.message);
      case UnknownException() when unknown != null:
        return unknown(_that.message, _that.cause);
      case _:
        return null;
    }
  }
}

/// @nodoc

class NetworkException extends AppException {
  const NetworkException({this.message}) : super._();

  @override
  final String? message;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NetworkExceptionCopyWith<NetworkException> get copyWith =>
      _$NetworkExceptionCopyWithImpl<NetworkException>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NetworkException &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AppException.network(message: $message)';
  }
}

/// @nodoc
abstract mixin class $NetworkExceptionCopyWith<$Res>
    implements $AppExceptionCopyWith<$Res> {
  factory $NetworkExceptionCopyWith(
          NetworkException value, $Res Function(NetworkException) _then) =
      _$NetworkExceptionCopyWithImpl;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$NetworkExceptionCopyWithImpl<$Res>
    implements $NetworkExceptionCopyWith<$Res> {
  _$NetworkExceptionCopyWithImpl(this._self, this._then);

  final NetworkException _self;
  final $Res Function(NetworkException) _then;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = freezed,
  }) {
    return _then(NetworkException(
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class AuthException extends AppException {
  const AuthException({this.message}) : super._();

  @override
  final String? message;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AuthExceptionCopyWith<AuthException> get copyWith =>
      _$AuthExceptionCopyWithImpl<AuthException>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AuthException &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AppException.auth(message: $message)';
  }
}

/// @nodoc
abstract mixin class $AuthExceptionCopyWith<$Res>
    implements $AppExceptionCopyWith<$Res> {
  factory $AuthExceptionCopyWith(
          AuthException value, $Res Function(AuthException) _then) =
      _$AuthExceptionCopyWithImpl;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$AuthExceptionCopyWithImpl<$Res>
    implements $AuthExceptionCopyWith<$Res> {
  _$AuthExceptionCopyWithImpl(this._self, this._then);

  final AuthException _self;
  final $Res Function(AuthException) _then;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = freezed,
  }) {
    return _then(AuthException(
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class NotFoundException extends AppException {
  const NotFoundException({this.message}) : super._();

  @override
  final String? message;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotFoundExceptionCopyWith<NotFoundException> get copyWith =>
      _$NotFoundExceptionCopyWithImpl<NotFoundException>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotFoundException &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AppException.notFound(message: $message)';
  }
}

/// @nodoc
abstract mixin class $NotFoundExceptionCopyWith<$Res>
    implements $AppExceptionCopyWith<$Res> {
  factory $NotFoundExceptionCopyWith(
          NotFoundException value, $Res Function(NotFoundException) _then) =
      _$NotFoundExceptionCopyWithImpl;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$NotFoundExceptionCopyWithImpl<$Res>
    implements $NotFoundExceptionCopyWith<$Res> {
  _$NotFoundExceptionCopyWithImpl(this._self, this._then);

  final NotFoundException _self;
  final $Res Function(NotFoundException) _then;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = freezed,
  }) {
    return _then(NotFoundException(
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class PermissionException extends AppException {
  const PermissionException({this.message}) : super._();

  @override
  final String? message;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PermissionExceptionCopyWith<PermissionException> get copyWith =>
      _$PermissionExceptionCopyWithImpl<PermissionException>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PermissionException &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AppException.permission(message: $message)';
  }
}

/// @nodoc
abstract mixin class $PermissionExceptionCopyWith<$Res>
    implements $AppExceptionCopyWith<$Res> {
  factory $PermissionExceptionCopyWith(
          PermissionException value, $Res Function(PermissionException) _then) =
      _$PermissionExceptionCopyWithImpl;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$PermissionExceptionCopyWithImpl<$Res>
    implements $PermissionExceptionCopyWith<$Res> {
  _$PermissionExceptionCopyWithImpl(this._self, this._then);

  final PermissionException _self;
  final $Res Function(PermissionException) _then;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = freezed,
  }) {
    return _then(PermissionException(
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class ValidationException extends AppException {
  const ValidationException({this.message}) : super._();

  @override
  final String? message;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ValidationExceptionCopyWith<ValidationException> get copyWith =>
      _$ValidationExceptionCopyWithImpl<ValidationException>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ValidationException &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AppException.validation(message: $message)';
  }
}

/// @nodoc
abstract mixin class $ValidationExceptionCopyWith<$Res>
    implements $AppExceptionCopyWith<$Res> {
  factory $ValidationExceptionCopyWith(
          ValidationException value, $Res Function(ValidationException) _then) =
      _$ValidationExceptionCopyWithImpl;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$ValidationExceptionCopyWithImpl<$Res>
    implements $ValidationExceptionCopyWith<$Res> {
  _$ValidationExceptionCopyWithImpl(this._self, this._then);

  final ValidationException _self;
  final $Res Function(ValidationException) _then;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = freezed,
  }) {
    return _then(ValidationException(
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class ServerException extends AppException {
  const ServerException({this.message}) : super._();

  @override
  final String? message;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ServerExceptionCopyWith<ServerException> get copyWith =>
      _$ServerExceptionCopyWithImpl<ServerException>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ServerException &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AppException.server(message: $message)';
  }
}

/// @nodoc
abstract mixin class $ServerExceptionCopyWith<$Res>
    implements $AppExceptionCopyWith<$Res> {
  factory $ServerExceptionCopyWith(
          ServerException value, $Res Function(ServerException) _then) =
      _$ServerExceptionCopyWithImpl;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$ServerExceptionCopyWithImpl<$Res>
    implements $ServerExceptionCopyWith<$Res> {
  _$ServerExceptionCopyWithImpl(this._self, this._then);

  final ServerException _self;
  final $Res Function(ServerException) _then;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = freezed,
  }) {
    return _then(ServerException(
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class LocationException extends AppException {
  const LocationException({this.message}) : super._();

  @override
  final String? message;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LocationExceptionCopyWith<LocationException> get copyWith =>
      _$LocationExceptionCopyWithImpl<LocationException>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LocationException &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AppException.location(message: $message)';
  }
}

/// @nodoc
abstract mixin class $LocationExceptionCopyWith<$Res>
    implements $AppExceptionCopyWith<$Res> {
  factory $LocationExceptionCopyWith(
          LocationException value, $Res Function(LocationException) _then) =
      _$LocationExceptionCopyWithImpl;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$LocationExceptionCopyWithImpl<$Res>
    implements $LocationExceptionCopyWith<$Res> {
  _$LocationExceptionCopyWithImpl(this._self, this._then);

  final LocationException _self;
  final $Res Function(LocationException) _then;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = freezed,
  }) {
    return _then(LocationException(
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class CacheException extends AppException {
  const CacheException({this.message}) : super._();

  @override
  final String? message;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CacheExceptionCopyWith<CacheException> get copyWith =>
      _$CacheExceptionCopyWithImpl<CacheException>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CacheException &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'AppException.cache(message: $message)';
  }
}

/// @nodoc
abstract mixin class $CacheExceptionCopyWith<$Res>
    implements $AppExceptionCopyWith<$Res> {
  factory $CacheExceptionCopyWith(
          CacheException value, $Res Function(CacheException) _then) =
      _$CacheExceptionCopyWithImpl;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$CacheExceptionCopyWithImpl<$Res>
    implements $CacheExceptionCopyWith<$Res> {
  _$CacheExceptionCopyWithImpl(this._self, this._then);

  final CacheException _self;
  final $Res Function(CacheException) _then;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = freezed,
  }) {
    return _then(CacheException(
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class UnknownException extends AppException {
  const UnknownException({this.message, this.cause}) : super._();

  @override
  final String? message;
  final Object? cause;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UnknownExceptionCopyWith<UnknownException> get copyWith =>
      _$UnknownExceptionCopyWithImpl<UnknownException>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnknownException &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other.cause, cause));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, message, const DeepCollectionEquality().hash(cause));

  @override
  String toString() {
    return 'AppException.unknown(message: $message, cause: $cause)';
  }
}

/// @nodoc
abstract mixin class $UnknownExceptionCopyWith<$Res>
    implements $AppExceptionCopyWith<$Res> {
  factory $UnknownExceptionCopyWith(
          UnknownException value, $Res Function(UnknownException) _then) =
      _$UnknownExceptionCopyWithImpl;
  @override
  @useResult
  $Res call({String? message, Object? cause});
}

/// @nodoc
class _$UnknownExceptionCopyWithImpl<$Res>
    implements $UnknownExceptionCopyWith<$Res> {
  _$UnknownExceptionCopyWithImpl(this._self, this._then);

  final UnknownException _self;
  final $Res Function(UnknownException) _then;

  /// Create a copy of AppException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = freezed,
    Object? cause = freezed,
  }) {
    return _then(UnknownException(
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      cause: freezed == cause ? _self.cause : cause,
    ));
  }
}

// dart format on
