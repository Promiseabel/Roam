/// Google Places API and venue-related constants.
abstract final class ApiConstants {
  /// Google Places API base URL.
  static const String placesBaseUrl =
      'https://maps.googleapis.com/maps/api/place';

  /// Default search radius in meters for nearby venue search.
  static const int defaultSearchRadiusMeters = 5000;

  /// Maximum number of venues returned per search request.
  static const int maxVenuesPerSearch = 20;

  /// Venue refresh interval — cached venue data older than this is re-fetched.
  static const Duration venueRefreshInterval = Duration(days: 7);

  /// Autocomplete input debounce duration.
  static const Duration autocompleteDebounce = Duration(milliseconds: 300);

  /// Dio connection timeout.
  static const Duration connectionTimeout = Duration(seconds: 10);

  /// Dio receive timeout.
  static const Duration receiveTimeout = Duration(seconds: 10);

  /// Place types relevant to Roam venue discovery.
  static const List<String> relevantPlaceTypes = [
    'restaurant',
    'bar',
    'cafe',
    'park',
    'library',
    'gym',
    'night_club',
    'shopping_mall',
  ];

  /// Constructs a Google Places photo URL from a [photoReference].
  static String photoUrl({
    required String photoReference,
    required String apiKey,
    int maxWidth = 400,
  }) =>
      'https://maps.googleapis.com/maps/api/place/photo'
      '?maxwidth=$maxWidth'
      '&photo_reference=$photoReference'
      '&key=$apiKey';
}
