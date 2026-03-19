import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:roam/core/utils/app_logger.dart';

/// Wraps the permission_handler package for requesting device permissions.
@lazySingleton
class PermissionService {
  /// Requests location permission (when in use).
  ///
  /// Returns the resulting [PermissionStatus].
  Future<PermissionStatus> requestLocationPermission() async {
    AppLogger.info(
      'Requesting location permission',
      tag: 'PermissionService',
    );
    final status = await Permission.locationWhenInUse.request();
    AppLogger.info(
      'Location permission result: $status',
      tag: 'PermissionService',
    );
    return status;
  }

  /// Requests notification permission.
  ///
  /// Returns the resulting [PermissionStatus].
  Future<PermissionStatus> requestNotificationPermission() async {
    AppLogger.info(
      'Requesting notification permission',
      tag: 'PermissionService',
    );
    final status = await Permission.notification.request();
    AppLogger.info(
      'Notification permission result: $status',
      tag: 'PermissionService',
    );
    return status;
  }

  /// Requests camera permission.
  ///
  /// Returns the resulting [PermissionStatus].
  Future<PermissionStatus> requestCameraPermission() async {
    AppLogger.info(
      'Requesting camera permission',
      tag: 'PermissionService',
    );
    final status = await Permission.camera.request();
    AppLogger.info(
      'Camera permission result: $status',
      tag: 'PermissionService',
    );
    return status;
  }
}
