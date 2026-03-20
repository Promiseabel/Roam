import 'package:freezed_annotation/freezed_annotation.dart';

part 'venue_event.freezed.dart';

/// Events for the VenueBloc.
@freezed
sealed class VenueEvent with _$VenueEvent {
  const factory VenueEvent.started(String venueId) = VenueStarted;
  const factory VenueEvent.refreshRequested() = VenueRefreshRequested;
}
