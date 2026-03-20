import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/check_in/data/models/check_in_model.dart';
import 'package:roam/features/discover/data/models/venue_model.dart';

part 'venue_detail.freezed.dart';

/// Aggregated venue data for the venue detail screen.
///
/// Combines venue metadata, active check-ins, events, and user context.
@freezed
abstract class VenueDetail with _$VenueDetail {
  const factory VenueDetail({
    required VenueModel venue,
    required List<CheckInModel> activeCheckIns,
    @Default([]) List<dynamic> activeEvents,
    @Default(false) bool isUserCheckedIn,
    double? userDistance,
  }) = _VenueDetail;
}
