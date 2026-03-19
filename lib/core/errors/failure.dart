import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/core/errors/app_exception.dart';

part 'failure.freezed.dart';

/// UI-safe failure representation.
///
/// BLoCs convert [AppException] into [Failure] so the presentation layer
/// never handles raw exceptions.
@freezed
sealed class Failure with _$Failure {
  const factory Failure.network({required String message}) = NetworkFailure;
  const factory Failure.auth({required String message}) = AuthFailure;
  const factory Failure.notFound({required String message}) = NotFoundFailure;
  const factory Failure.permission({required String message}) =
      PermissionFailure;
  const factory Failure.validation({required String message}) =
      ValidationFailure;
  const factory Failure.server({required String message}) = ServerFailure;
  const factory Failure.location({required String message}) = LocationFailure;
  const factory Failure.unknown({required String message}) = UnknownFailure;

  /// Converts an exception into a UI-safe [Failure].
  factory Failure.fromException(Object e) {
    if (e is AppException) {
      return e.when(
        network: (msg) => Failure.network(message: msg ?? 'Network error'),
        auth: (msg) => Failure.auth(message: msg ?? 'Authentication error'),
        notFound: (msg) => Failure.notFound(message: msg ?? 'Not found'),
        permission: (msg) =>
            Failure.permission(message: msg ?? 'Permission denied'),
        validation: (msg) =>
            Failure.validation(message: msg ?? 'Validation error'),
        server: (msg) => Failure.server(message: msg ?? 'Server error'),
        location: (msg) =>
            Failure.location(message: msg ?? 'Location error'),
        cache: (msg) => Failure.server(message: msg ?? 'Cache error'),
        unknown: (msg, _) =>
            Failure.unknown(message: msg ?? 'An unexpected error occurred'),
      );
    }
    return Failure.unknown(message: e.toString());
  }
}
