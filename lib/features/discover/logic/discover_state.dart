import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/discover/data/models/map_pin_data.dart';
import 'package:roam/features/discover/data/models/place_prediction.dart';
import 'package:roam/features/discover/data/models/venue_model.dart';

part 'discover_state.freezed.dart';

/// Single-state class for DiscoverBloc.
///
/// Uses a flat structure with `isLoading` and `error` flags rather than
/// sealed variants, so the map can stay rendered while sub-operations
/// (search, pin refresh) happen in the background.
@freezed
abstract class DiscoverState with _$DiscoverState {
  const factory DiscoverState({
    required List<VenueModel> venues,
    required List<MapPinData> pins,
    @Default([]) List<PlacePrediction> autocompleteResults,
    @Default(false) bool isLoading,
    String? error,
    double? userLat,
    double? userLng,
    String? selectedVenueId,
  }) = _DiscoverState;

  factory DiscoverState.initial() => const DiscoverState(venues: [], pins: []);
}
