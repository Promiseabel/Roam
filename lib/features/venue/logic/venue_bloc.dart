import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/check_in/data/repositories/check_in_repository.dart';
import 'package:roam/features/discover/data/repositories/venue_repository.dart';
import 'package:roam/features/venue/logic/venue_event.dart';
import 'package:roam/features/venue/logic/venue_state.dart';

/// Manages the venue detail screen — venue data and live check-in list.
@injectable
class VenueBloc extends Bloc<VenueEvent, VenueState> {
  VenueBloc(this._venueRepository, this._checkInRepository)
      : super(const VenueState.initial()) {
    on<VenueStarted>(_onStarted);
    on<VenueRefreshRequested>(_onRefreshRequested);
  }

  final VenueRepository _venueRepository;
  final CheckInRepository _checkInRepository;

  static const String _tag = 'VenueBloc';

  String? _venueId;

  Future<void> _onStarted(
    VenueStarted event,
    Emitter<VenueState> emit,
  ) async {
    _venueId = event.venueId;
    emit(const VenueState.loading());

    try {
      final venue = await _venueRepository.getVenueDetail(event.venueId);

      // Subscribe to live check-in stream via emit.forEach.
      await emit.forEach<List<dynamic>>(
        _checkInRepository.getActiveCheckInsStream(event.venueId),
        onData: (checkIns) => VenueState.loaded(
          venue: venue,
          activeCheckIns: checkIns
              .cast(), // CheckInModel list from stream
        ),
        onError: (error, stackTrace) {
          AppLogger.error(
            'Check-in stream error: $error',
            tag: _tag,
            error: error,
          );
          return VenueState.loaded(
            venue: venue,
            activeCheckIns: const [],
          );
        },
      );
    } on AppException catch (e) {
      AppLogger.error(
        'Failed to load venue: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(VenueState.error(e.userFriendlyMessage));
    } on Exception catch (e) {
      AppLogger.error(
        'Unexpected error loading venue: $e',
        tag: _tag,
        error: e,
      );
      emit(const VenueState.error('An unexpected error occurred.'));
    }
  }

  Future<void> _onRefreshRequested(
    VenueRefreshRequested event,
    Emitter<VenueState> emit,
  ) async {
    final venueId = _venueId;
    if (venueId == null) return;

    try {
      final venue = await _venueRepository.getVenueDetail(venueId);

      await emit.forEach<List<dynamic>>(
        _checkInRepository.getActiveCheckInsStream(venueId),
        onData: (checkIns) => VenueState.loaded(
          venue: venue,
          activeCheckIns: checkIns.cast(),
        ),
        onError: (error, stackTrace) {
          AppLogger.error(
            'Check-in stream error on refresh: $error',
            tag: _tag,
            error: error,
          );
          return VenueState.loaded(
            venue: venue,
            activeCheckIns: const [],
          );
        },
      );
    } on AppException catch (e) {
      AppLogger.error(
        'Failed to refresh venue: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(VenueState.error(e.userFriendlyMessage));
    } on Exception catch (e) {
      AppLogger.error(
        'Unexpected error refreshing venue: $e',
        tag: _tag,
        error: e,
      );
      emit(const VenueState.error('An unexpected error occurred.'));
    }
  }
}
