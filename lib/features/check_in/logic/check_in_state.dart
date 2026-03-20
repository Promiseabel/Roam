import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/check_in/data/models/check_in_model.dart';
import 'package:roam/features/discover/data/models/venue_model.dart';

part 'check_in_state.freezed.dart';

/// States for the check-in flow.
///
/// Flow: initial -> selectingVibe(venue) -> checkingIn -> checkedIn(checkIn)
/// Error can occur at any transition point.
@freezed
sealed class CheckInState with _$CheckInState {
  const factory CheckInState.initial() = CheckInInitial;
  const factory CheckInState.selectingVibe({required VenueModel venue}) =
      CheckInSelectingVibe;
  const factory CheckInState.checkingIn() = CheckInCheckingIn;
  const factory CheckInState.checkedIn({required CheckInModel checkIn}) =
      CheckInCheckedIn;
  const factory CheckInState.error(String message) = CheckInError;
}
