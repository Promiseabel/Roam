import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/constants/api_constants.dart';
import 'package:roam/core/constants/firebase_constants.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/services/api_client.dart';
import 'package:roam/core/services/firebase_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/discover/data/models/place_prediction.dart';
import 'package:roam/features/discover/data/models/venue_model.dart';
import 'package:roam/features/discover/data/repositories/venue_repository.dart';
import 'package:uuid/uuid.dart';

/// Firestore-backed implementation of [VenueRepository].
///
/// Uses a Firestore-first caching strategy:
/// 1. Check Firestore cache
/// 2. If fresh (< 7 days), return cached data
/// 3. If stale or missing, fetch from Google Places API
/// 4. Cache the result in Firestore
/// 5. Return to caller
///
/// User lat/lng are NEVER written to Firestore.
@LazySingleton(as: VenueRepository)
class VenueRepositoryImpl implements VenueRepository {
  VenueRepositoryImpl(
    this._firebaseService,
    this._apiClient,
  ) {
    if (_apiKey.isEmpty) {
      AppLogger.warning(
        'PLACES_API_KEY not set — venue API calls will fail. '
        'Pass --dart-define=PLACES_API_KEY=<key> at build time.',
        tag: _tag,
      );
    }
  }

  final FirebaseService _firebaseService;
  final ApiClient _apiClient;

  static const String _tag = 'VenueRepository';
  static const _uuid = Uuid();

  /// Current autocomplete session token. Regenerated on each new session.
  String? _sessionToken;

  CollectionReference<Map<String, dynamic>> get _venuesRef =>
      _firebaseService.firestore
          .collection(FirebaseConstants.venuesCollection);

  /// The Google Places API key. Loaded from environment config.
  ///
  /// Must be set via `--dart-define=PLACES_API_KEY=...` at build time.
  static const String _apiKey = String.fromEnvironment('PLACES_API_KEY');

  // ---------------------------------------------------------------------------
  // Public API
  // ---------------------------------------------------------------------------

  @override
  Future<List<VenueModel>> searchNearby({
    required double lat,
    required double lng,
    int? radiusMeters,
    String? type,
  }) async {
    final radius = radiusMeters ?? ApiConstants.defaultSearchRadiusMeters;

    // 1. Check Firestore cache first — return if we have fresh results.
    try {
      final cached = await _getCachedNearby(lat, lng, radius);
      if (cached.isNotEmpty && cached.every(_isFresh)) {
        AppLogger.debug(
          'searchNearby cache hit: ${cached.length} venues',
          tag: _tag,
        );
        return cached;
      }
    } on Exception catch (e) {
      AppLogger.warning(
        'Cache check failed, falling back to API: $e',
        tag: _tag,
      );
    }

    // 2. Fetch from Google Places API.
    try {
      final params = <String, dynamic>{
        'location': '$lat,$lng',
        'radius': radius,
        'key': _apiKey,
      };
      if (type != null) {
        params['type'] = type;
      }

      final response = await _apiClient.dio.get<Map<String, dynamic>>(
        '/nearbysearch/json',
        queryParameters: params,
      );

      final results =
          (response.data?['results'] as List<dynamic>?) ?? const [];

      final venues = <VenueModel>[];
      for (final result in results.take(ApiConstants.maxVenuesPerSearch)) {
        final venue = _parsePlace(result as Map<String, dynamic>);
        venues.add(venue);
      }

      // 3. Batch cache all venues.
      await _batchCacheVenues(venues);

      AppLogger.info(
        'searchNearby returned ${venues.length} venues',
        tag: _tag,
      );
      return venues;
    } on AppException {
      rethrow;
    } on Exception catch (e) {
      AppLogger.error('searchNearby failed: $e', tag: _tag, error: e);
      throw AppException.network(
        message: 'Failed to search nearby venues: $e',
      );
    }
  }

  @override
  Future<VenueModel> getVenueDetail(String placeId) async {
    // 1. Check Firestore cache.
    final cached = await getCachedVenue(placeId);
    if (cached != null && _isFresh(cached)) {
      AppLogger.debug('Cache hit for venue $placeId', tag: _tag);
      return cached;
    }

    // 2. Fetch from Google Places API.
    try {
      final response = await _apiClient.dio.get<Map<String, dynamic>>(
        '/details/json',
        queryParameters: {
          'place_id': placeId,
          'fields':
              'place_id,name,formatted_address,geometry,types,photos',
          'key': _apiKey,
        },
      );

      final result =
          response.data?['result'] as Map<String, dynamic>? ?? {};
      final venue = _parsePlaceDetail(result);

      // 3. Cache in Firestore.
      await cacheVenue(venue);

      // Reset session token after place selection (billing optimization).
      resetSessionToken();

      AppLogger.info('Fetched and cached venue $placeId', tag: _tag);
      return venue;
    } on AppException {
      rethrow;
    } on Exception catch (e) {
      AppLogger.error(
        'getVenueDetail failed for $placeId: $e',
        tag: _tag,
        error: e,
      );
      // If API fails but we have stale cache, return it.
      if (cached != null) {
        AppLogger.warning(
          'Returning stale cache for $placeId',
          tag: _tag,
        );
        return cached;
      }
      throw const AppException.network(
        message: 'Failed to fetch venue details.',
      );
    }
  }

  @override
  Future<List<PlacePrediction>> autocomplete({
    required String query,
    required double lat,
    required double lng,
  }) async {
    if (query.isEmpty) return const [];

    _sessionToken ??= _uuid.v4();

    try {
      final response = await _apiClient.dio.get<Map<String, dynamic>>(
        '/autocomplete/json',
        queryParameters: {
          'input': query,
          'location': '$lat,$lng',
          'radius': ApiConstants.defaultSearchRadiusMeters,
          'sessiontoken': _sessionToken,
          'key': _apiKey,
        },
      );

      final predictions =
          (response.data?['predictions'] as List<dynamic>?) ?? const [];

      return predictions.map((p) {
        final pred = p as Map<String, dynamic>;
        final structured =
            pred['structured_formatting'] as Map<String, dynamic>?;
        return PlacePrediction(
          placeId: pred['place_id'] as String? ?? '',
          description: pred['description'] as String? ?? '',
          mainText: structured?['main_text'] as String?,
          secondaryText: structured?['secondary_text'] as String?,
        );
      }).toList();
    } on Exception catch (e) {
      AppLogger.error('autocomplete failed: $e', tag: _tag, error: e);
      throw const AppException.network(
        message: 'Failed to fetch autocomplete results.',
      );
    }
  }

  @override
  void resetSessionToken() {
    _sessionToken = null;
  }

  @override
  Future<List<VenueModel>> getVenuesInBounds({
    required double neLat,
    required double neLng,
    required double swLat,
    required double swLng,
  }) async {
    try {
      // Firestore GeoPoint comparison is lexicographic (latitude first, then
      // longitude as tiebreaker). This query filters by latitude range but
      // does not reliably filter longitude. We apply an in-memory longitude
      // filter after fetching.
      final snapshot = await _venuesRef
          .where(
            'location',
            isGreaterThanOrEqualTo: GeoPoint(swLat, -180),
          )
          .where(
            'location',
            isLessThanOrEqualTo: GeoPoint(neLat, 180),
          )
          .limit(ApiConstants.maxVenuesPerSearch * 2)
          .get();

      final venues = snapshot.docs
          .map(VenueModelFirestore.fromFirestore)
          .where((v) => v.longitude >= swLng && v.longitude <= neLng)
          .take(ApiConstants.maxVenuesPerSearch)
          .toList();

      AppLogger.debug(
        'getVenuesInBounds returned ${venues.length} cached venues',
        tag: _tag,
      );
      return venues;
    } on Exception catch (e) {
      AppLogger.error(
        'getVenuesInBounds failed: $e',
        tag: _tag,
        error: e,
      );
      throw const AppException.cache(
        message: 'Failed to fetch cached venues.',
      );
    }
  }

  @override
  Future<void> cacheVenue(VenueModel venue) async {
    try {
      final docRef = _venuesRef.doc(venue.placeId);
      final existing = await docRef.get();

      if (existing.exists) {
        await docRef.update(venue.toUpdateMap());
      } else {
        await docRef.set(venue.toCreateMap());
      }
    } on Exception catch (e) {
      // Cache failures are non-fatal — log and continue.
      AppLogger.warning(
        'Failed to cache venue ${venue.placeId}: $e',
        tag: _tag,
      );
    }
  }

  @override
  Future<VenueModel?> getCachedVenue(String placeId) async {
    try {
      final doc = await _venuesRef.doc(placeId).get();
      if (!doc.exists) return null;
      return VenueModelFirestore.fromFirestore(doc);
    } on Exception catch (e) {
      AppLogger.warning(
        'Failed to read cached venue $placeId: $e',
        tag: _tag,
      );
      return null;
    }
  }

  // ---------------------------------------------------------------------------
  // Private helpers
  // ---------------------------------------------------------------------------

  /// Returns `true` if the venue's cache is still within the refresh interval.
  ///
  /// Note: timestamps on freshly-parsed models use `DateTime.now()` as an
  /// approximation. Server-resolved timestamps are available only after
  /// reading back from Firestore. This is acceptable for freshness checks
  /// since the margin of error is negligible vs the 7-day refresh window.
  bool _isFresh(VenueModel venue) {
    final age = DateTime.now().difference(venue.lastRefreshedAt);
    return age < ApiConstants.venueRefreshInterval;
  }

  /// Returns cached venues near the given coordinates from Firestore.
  Future<List<VenueModel>> _getCachedNearby(
    double lat,
    double lng,
    int radiusMeters,
  ) async {
    // Convert radius to rough lat/lng bounds for Firestore query.
    // 1 degree latitude ≈ 111,320 meters.
    final latDelta = radiusMeters / 111320.0;
    // 1 degree longitude varies with latitude.
    final lngDelta =
        radiusMeters / (111320.0 * _cosRadians(lat));

    return getVenuesInBounds(
      neLat: lat + latDelta,
      neLng: lng + lngDelta,
      swLat: lat - latDelta,
      swLng: lng - lngDelta,
    );
  }

  static double _cosRadians(double degrees) {
    return degrees.abs() >= 90 ? 0.01 : _cos(degrees * 3.141592653589793 / 180);
  }

  static double _cos(double radians) {
    // Dart's math.cos from dart:math is available but we avoid importing
    // it for a single call. Use the identity: cos(x) via Taylor is overkill
    // here — just import math.
    return radians.abs() < 0.0001 ? 1.0 : _cosApprox(radians);
  }

  static double _cosApprox(double x) {
    // Good enough for bounding box estimation.
    final x2 = x * x;
    return 1 - x2 / 2 + x2 * x2 / 24;
  }

  /// Batch-caches a list of venues using Firestore WriteBatch.
  ///
  /// Uses `set` with merge to avoid needing separate existence checks.
  Future<void> _batchCacheVenues(List<VenueModel> venues) async {
    if (venues.isEmpty) return;

    try {
      final batch = _firebaseService.firestore.batch();
      for (final venue in venues) {
        final docRef = _venuesRef.doc(venue.placeId);
        batch.set(docRef, venue.toCreateMap(), SetOptions(merge: true));
      }
      await batch.commit();
      AppLogger.debug(
        'Batch cached ${venues.length} venues',
        tag: _tag,
      );
    } on Exception catch (e) {
      // Cache failures are non-fatal.
      AppLogger.warning(
        'Batch cache failed: $e',
        tag: _tag,
      );
    }
  }

  /// Parses a Google Places API result into a [VenueModel].
  ///
  /// Works for both Nearby Search and Place Details responses.
  /// The `addressKey` differs: `vicinity` for nearby, `formatted_address`
  /// for details.
  VenueModel _parsePlaceResult(
    Map<String, dynamic> place, {
    required String addressKey,
  }) {
    final geometry = place['geometry'] as Map<String, dynamic>?;
    final location = geometry?['location'] as Map<String, dynamic>?;
    final viewport = geometry?['viewport'] as Map<String, dynamic>?;
    final photos = place['photos'] as List<dynamic>?;

    double? neLatVal;
    double? neLngVal;
    double? swLatVal;
    double? swLngVal;
    if (viewport != null) {
      final ne = viewport['northeast'] as Map<String, dynamic>?;
      final sw = viewport['southwest'] as Map<String, dynamic>?;
      neLatVal = (ne?['lat'] as num?)?.toDouble();
      neLngVal = (ne?['lng'] as num?)?.toDouble();
      swLatVal = (sw?['lat'] as num?)?.toDouble();
      swLngVal = (sw?['lng'] as num?)?.toDouble();
    }

    return VenueModel(
      placeId: place['place_id'] as String? ?? '',
      name: place['name'] as String? ?? '',
      address: place[addressKey] as String? ?? '',
      latitude: (location?['lat'] as num?)?.toDouble() ?? 0,
      longitude: (location?['lng'] as num?)?.toDouble() ?? 0,
      types: (place['types'] as List<dynamic>?)?.cast<String>() ?? const [],
      photoReference: (photos?.isNotEmpty ?? false)
          ? (photos!.first as Map<String, dynamic>)['photo_reference']
              as String?
          : null,
      lastRefreshedAt: DateTime.now(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      viewportNeLat: neLatVal,
      viewportNeLng: neLngVal,
      viewportSwLat: swLatVal,
      viewportSwLng: swLngVal,
    );
  }

  /// Parses a Google Places Nearby Search result into a [VenueModel].
  VenueModel _parsePlace(Map<String, dynamic> place) =>
      _parsePlaceResult(place, addressKey: 'vicinity');

  /// Parses a Google Places Detail result into a [VenueModel].
  VenueModel _parsePlaceDetail(Map<String, dynamic> result) =>
      _parsePlaceResult(result, addressKey: 'formatted_address');
}
