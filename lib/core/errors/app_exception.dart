import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_exception.freezed.dart';

/// Typed exception hierarchy for the app.
///
/// Repositories catch platform exceptions and throw these.
/// BLoCs convert them to `Failure` for the UI layer.
@freezed
sealed class AppException with _$AppException implements Exception {
  const AppException._();

  const factory AppException.network({String? message}) = NetworkException;
  const factory AppException.auth({String? message}) = AuthException;
  const factory AppException.notFound({String? message}) = NotFoundException;
  const factory AppException.permission({String? message}) = PermissionException;
  const factory AppException.validation({String? message}) =
      ValidationException;
  const factory AppException.server({String? message}) = ServerException;
  const factory AppException.location({String? message}) = LocationException;
  const factory AppException.cache({String? message}) = CacheException;
  const factory AppException.unknown({String? message, Object? cause}) =
      UnknownException;

  /// Returns a user-safe message suitable for display in the UI.
  String get userFriendlyMessage => when(
        network: (msg) => msg ?? 'Please check your internet connection.',
        auth: (msg) => msg ?? 'Authentication failed. Please sign in again.',
        notFound: (msg) => msg ?? 'The requested item was not found.',
        permission: (msg) => msg ?? 'You do not have permission.',
        validation: (msg) => msg ?? 'Please check your input.',
        server: (msg) => msg ?? 'Something went wrong. Please try again.',
        location: (msg) => msg ?? 'Unable to access your location.',
        cache: (msg) => msg ?? 'Cache error. Please try again.',
        unknown: (msg, _) => msg ?? 'An unexpected error occurred.',
      );
}
