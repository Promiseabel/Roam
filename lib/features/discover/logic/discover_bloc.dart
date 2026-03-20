import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/constants/api_constants.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/services/location_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/discover/data/models/map_pin_data.dart';
import 'package:roam/features/discover/data/models/venue_model.dart';
import 'package:roam/features/discover/data/repositories/venue_repository.dart';
import 'package:roam/features/discover/logic/discover_event.dart';
import 'package:roam/features/discover/logic/discover_state.dart';

/// Manages the Discover map screen — venue loading, search, and pin selection.
@injectable
class DiscoverBloc extends Bloc<DiscoverEvent, DiscoverState> {
  DiscoverBloc(this._venueRepository, this._locationService)
      : super(DiscoverState.initial()) {
    on<DiscoverStarted>(_onStarted);
    on<DiscoverMapMoved>(_onMapMoved, transformer: restartable());
    on<DiscoverVenueSelected>(_onVenueSelected);
    on<DiscoverSearchQueryChanged>(
      _onSearchQueryChanged,
      transformer: restartable(),
    );
    on<DiscoverErrorCleared>(_onErrorCleared);
  }

  final VenueRepository _venueRepository;
  final LocationService _locationService;

  static const String _tag = 'DiscoverBloc';

  Future<void> _onStarted(
    DiscoverStarted event,
    Emitter<DiscoverState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final position = await _locationService.getCurrentPosition();
      final venues = await _venueRepository.searchNearby(
        lat: position.latitude,
        lng: position.longitude,
      );
      final pins = _venuesToPins(venues);

      emit(
        state.copyWith(
          isLoading: false,
          venues: venues,
          pins: pins,
          userLat: position.latitude,
          userLng: position.longitude,
        ),
      );
    } on AppException catch (e) {
      AppLogger.error(
        'Failed to load discover: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(state.copyWith(isLoading: false, error: e.userFriendlyMessage));
    } on Exception catch (e) {
      AppLogger.error(
        'Unexpected error on started: $e',
        tag: _tag,
        error: e,
      );
      emit(
        state.copyWith(
          isLoading: false,
          error: 'An unexpected error occurred.',
        ),
      );
    }
  }

  Future<void> _onMapMoved(
    DiscoverMapMoved event,
    Emitter<DiscoverState> emit,
  ) async {
    try {
      final bounds = event.bounds;
      final venues = await _venueRepository.getVenuesInBounds(
        neLat: bounds.northeast.latitude,
        neLng: bounds.northeast.longitude,
        swLat: bounds.southwest.latitude,
        swLng: bounds.southwest.longitude,
      );
      final pins = _venuesToPins(venues);

      emit(state.copyWith(venues: venues, pins: pins, error: null));
    } on AppException catch (e) {
      AppLogger.error(
        'Failed on map moved: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(state.copyWith(error: e.userFriendlyMessage));
    }
  }

  Future<void> _onVenueSelected(
    DiscoverVenueSelected event,
    Emitter<DiscoverState> emit,
  ) async {
    _venueRepository.resetSessionToken();
    emit(state.copyWith(selectedVenueId: event.venueId));
  }

  void _onErrorCleared(
    DiscoverErrorCleared event,
    Emitter<DiscoverState> emit,
  ) {
    emit(state.copyWith(error: null));
  }

  Future<void> _onSearchQueryChanged(
    DiscoverSearchQueryChanged event,
    Emitter<DiscoverState> emit,
  ) async {
    final query = event.query.trim();
    if (query.isEmpty) {
      emit(state.copyWith(autocompleteResults: []));
      return;
    }

    // Debounce: restartable() cancels this future on new events,
    // preventing API calls until the user pauses typing.
    await Future<void>.delayed(ApiConstants.autocompleteDebounce);

    try {
      final results = await _venueRepository.autocomplete(
        query: query,
        lat: state.userLat ?? 0,
        lng: state.userLng ?? 0,
      );
      emit(state.copyWith(autocompleteResults: results, error: null));
    } on AppException catch (e) {
      AppLogger.error(
        'Autocomplete failed: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(state.copyWith(error: e.userFriendlyMessage));
    }
  }

  List<MapPinData> _venuesToPins(List<VenueModel> venues) {
    return venues
        .map(
          (v) => MapPinData(
            placeId: v.placeId,
            name: v.name,
            latitude: v.latitude,
            longitude: v.longitude,
            checkInCount: v.activeCheckInCount,
          ),
        )
        .toList();
  }
}
