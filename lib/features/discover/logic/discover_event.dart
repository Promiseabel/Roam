import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

part 'discover_event.freezed.dart';

/// Events for the DiscoverBloc.
@freezed
sealed class DiscoverEvent with _$DiscoverEvent {
  const factory DiscoverEvent.started() = DiscoverStarted;
  const factory DiscoverEvent.mapMoved({required LatLngBounds bounds}) =
      DiscoverMapMoved;
  const factory DiscoverEvent.venueSelected(String venueId) =
      DiscoverVenueSelected;
  const factory DiscoverEvent.searchQueryChanged(String query) =
      DiscoverSearchQueryChanged;
  const factory DiscoverEvent.errorCleared() = DiscoverErrorCleared;
}
