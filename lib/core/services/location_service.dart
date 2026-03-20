import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/utils/app_logger.dart';

/// Provides device location access and distance calculations.
///
/// Uses [Geolocator] under the hood. Throws [AppException.location] on failure.
@lazySingleton
class LocationService {
  static const String _tag = 'LocationService';

  /// Returns the device's current position with high accuracy.
  ///
  /// Checks and requests permissions before accessing location.
  Future<Position> getCurrentPosition() async {
    final permission = await _ensurePermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw const AppException.location(
        message: 'Location permission denied.',
      );
    }

    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      AppLogger.debug(
        'Position: ${position.latitude}, ${position.longitude}',
        tag: _tag,
      );
      return position;
    } on Exception catch (e) {
      AppLogger.error(
        'getCurrentPosition failed: $e',
        tag: _tag,
        error: e,
      );
      throw const AppException.location(
        message: 'Unable to determine your location.',
      );
    }
  }

  /// Returns the distance in meters between two coordinate pairs.
  double getDistanceBetween({
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
  }) {
    return Geolocator.distanceBetween(startLat, startLng, endLat, endLng);
  }

  /// Returns `true` if the device is within [radiusMeters] of the venue.
  Future<bool> isWithinProximity({
    required double venueLat,
    required double venueLng,
    required double radiusMeters,
  }) async {
    final position = await getCurrentPosition();
    final distance = getDistanceBetween(
      startLat: position.latitude,
      startLng: position.longitude,
      endLat: venueLat,
      endLng: venueLng,
    );
    return distance <= radiusMeters;
  }

  /// Ensures location services are enabled and permissions are granted.
  Future<LocationPermission> _ensurePermission() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw const AppException.location(
        message: 'Location services are disabled.',
      );
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission;
  }
}
