import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/waves/data/models/wave_model.dart';
import 'package:roam/features/waves/data/repositories/wave_repository.dart';
import 'package:roam/features/waves/logic/waves_event.dart';
import 'package:roam/features/waves/logic/waves_state.dart';
import 'package:rxdart/rxdart.dart';

/// Manages wave list streams (received, sent, mutual) for the Waves tab.
///
/// Subscribes to three Firestore streams via [WaveRepository] and combines
/// them into a single [WavesLoaded] state using [Rx.combineLatest3].
@injectable
class WavesBloc extends Bloc<WavesEvent, WavesState> {
  WavesBloc(this._waveRepository) : super(const WavesState.initial()) {
    on<WavesStarted>(_onStarted);
    on<WavesRefreshRequested>(_onRefreshRequested);
  }

  final WaveRepository _waveRepository;

  static const String _tag = 'WavesBloc';

  /// The userId from the most recent [WavesStarted] event.
  /// Stored so [WavesRefreshRequested] can re-subscribe without requiring
  /// the caller to pass the userId again.
  String? _currentUserId;

  Future<void> _onStarted(
    WavesStarted event,
    Emitter<WavesState> emit,
  ) async {
    _currentUserId = event.userId;
    AppLogger.info('Starting wave streams for user: ${event.userId}', tag: _tag);
    emit(const WavesState.loading());

    await _subscribeToStreams(event.userId, emit);
  }

  Future<void> _onRefreshRequested(
    WavesRefreshRequested event,
    Emitter<WavesState> emit,
  ) async {
    final userId = _currentUserId;
    if (userId == null) {
      AppLogger.warning(
        'Refresh requested but no userId set. Ignoring.',
        tag: _tag,
      );
      return;
    }

    AppLogger.info('Refreshing wave streams for user: $userId', tag: _tag);
    emit(const WavesState.loading());

    await _subscribeToStreams(userId, emit);
  }

  /// Subscribes to the combined wave streams via `emit.forEach`.
  ///
  /// `emit.forEach` automatically cancels the previous subscription when
  /// a new event handler is invoked, so there is no need for manual
  /// StreamSubscription management.
  Future<void> _subscribeToStreams(
    String userId,
    Emitter<WavesState> emit,
  ) async {
    await emit.forEach<(List<WaveModel>, List<WaveModel>, List<WaveModel>)>(
      Rx.combineLatest3(
        _waveRepository.getReceivedWavesStream(userId),
        _waveRepository.getSentWavesStream(userId),
        _waveRepository.getMutualWavesStream(userId),
        (received, sent, mutual) => (received, sent, mutual),
      ),
      onData: (data) {
        AppLogger.debug(
          'Waves updated — received: ${data.$1.length}, '
          'sent: ${data.$2.length}, mutual: ${data.$3.length}',
          tag: _tag,
        );
        return WavesState.loaded(
          received: data.$1,
          sent: data.$2,
          mutual: data.$3,
        );
      },
      onError: (error, stackTrace) {
        final message = error is AppException
            ? error.userFriendlyMessage
            : 'Failed to load waves.';

        AppLogger.error(
          'Wave stream error: $message',
          tag: _tag,
          error: error,
          stackTrace: stackTrace,
        );

        return WavesState.error(message);
      },
    );
  }
}
