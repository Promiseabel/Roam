import 'package:roam/features/discover/data/models/place_prediction.dart';
import 'package:roam/features/discover/data/models/venue_model.dart';

/// Abstract interface for venue data access.
///
/// Combines Firestore caching with Google Places API for fresh data.
abstract class VenueRepository {
  /// Searches for nearby venues around the given coordinates.
  ///
  /// Returns cached Firestore data when fresh, otherwise fetches from
  /// Google Places API and caches the result.
  Future<List<VenueModel>> searchNearby({
    required double lat,
    required double lng,
    int? radiusMeters,
    String? type,
  });

  /// Returns full venue details for a single [placeId].
  ///
  /// Checks Firestore cache first; falls back to Google Places API.
  Future<VenueModel> getVenueDetail(String placeId);

  /// Returns autocomplete predictions for the given [query].
  ///
  /// Uses session tokens to optimize Google Places API billing.
  Future<List<PlacePrediction>> autocomplete({
    required String query,
    required double lat,
    required double lng,
  });

  /// Returns cached venues within the given map bounds.
  ///
  /// Only queries Firestore — does not call the Places API.
  Future<List<VenueModel>> getVenuesInBounds({
    required double neLat,
    required double neLng,
    required double swLat,
    required double swLng,
  });

  /// Writes or updates a [VenueModel] in the Firestore cache.
  Future<void> cacheVenue(VenueModel venue);

  /// Returns a cached venue by [placeId], or `null` if not found.
  Future<VenueModel?> getCachedVenue(String placeId);

  /// Resets the autocomplete session token.
  ///
  /// Call after a place is selected to end the billing session.
  void resetSessionToken();
}
