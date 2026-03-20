import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/check_in/data/models/check_in_model.dart';
import 'package:roam/features/discover/data/models/venue_model.dart';

part 'venue_state.freezed.dart';

/// States for the VenueBloc.
@freezed
sealed class VenueState with _$VenueState {
  const factory VenueState.initial() = VenueInitial;
  const factory VenueState.loading() = VenueLoading;
  const factory VenueState.loaded({
    required VenueModel venue,
    required List<CheckInModel> activeCheckIns,
    @Default([]) List<dynamic> activeEvents,
  }) = VenueLoaded;
  const factory VenueState.error(String message) = VenueError;
}
