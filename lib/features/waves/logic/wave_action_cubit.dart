import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/waves/data/repositories/wave_repository.dart';
import 'package:roam/features/waves/logic/wave_action_state.dart';

/// Handles individual wave actions: sending a wave and dismissing a wave.
///
/// This is separate from `WavesBloc` because it manages discrete user actions
/// (request/response) rather than continuous stream subscriptions. Used
/// primarily from the venue detail screen's wave button.
@injectable
class WaveActionCubit extends Cubit<WaveActionState> {
  WaveActionCubit(this._waveRepository) : super(const WaveActionState.idle());

  final WaveRepository _waveRepository;

  static const String _tag = 'WaveActionCubit';

  Timer? _resetTimer;

  /// Sends a wave from one user to another at a specific venue.
  ///
  /// The repository handles duplicate and blocked-user checks internally.
  /// On success, emits `WaveActionSent` briefly, then resets to idle.
  Future<void> sendWave({
    required String fromUserId,
    required String toUserId,
    required String venueId,
    required String fromUserName,
    required String toUserName,
    required String venueName,
    String? fromUserPhotoUrl,
    String? toUserPhotoUrl,
  }) async {
    emit(const WaveActionState.sending());

    try {
      AppLogger.info(
        'Sending wave from $fromUserId to $toUserId at venue $venueId',
        tag: _tag,
      );

      final wave = await _waveRepository.sendWave(
        fromUserId: fromUserId,
        toUserId: toUserId,
        venueId: venueId,
        fromUserName: fromUserName,
        toUserName: toUserName,
        venueName: venueName,
        fromUserPhotoUrl: fromUserPhotoUrl,
        toUserPhotoUrl: toUserPhotoUrl,
      );

      AppLogger.info('Wave sent successfully: ${wave.id}', tag: _tag);
      emit(WaveActionState.sent(wave));
      _scheduleResetToIdle();
    } on AppException catch (e) {
      AppLogger.error(
        'Send wave failed: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(WaveActionState.error(e.userFriendlyMessage));
      _scheduleResetToIdle();
    } on Exception catch (e) {
      AppLogger.error(
        'Unexpected error sending wave: $e',
        tag: _tag,
        error: e,
      );
      emit(
        const WaveActionState.error(
          'Failed to send wave. Please try again.',
        ),
      );
      _scheduleResetToIdle();
    }
  }

  /// Dismisses (soft-deletes) a wave by its ID.
  Future<void> dismissWave(String waveId) async {
    try {
      AppLogger.info('Dismissing wave: $waveId', tag: _tag);
      await _waveRepository.dismissWave(waveId);
      AppLogger.info('Wave dismissed: $waveId', tag: _tag);
      emit(const WaveActionState.idle());
    } on AppException catch (e) {
      AppLogger.error(
        'Dismiss wave failed: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(WaveActionState.error(e.userFriendlyMessage));
      _scheduleResetToIdle();
    }
  }

  /// Resets state to idle after a 2-second delay.
  ///
  /// Uses a cancellable Timer instead of Future.delayed to prevent
  /// emit-after-close if the cubit is disposed during the delay.
  void _scheduleResetToIdle() {
    _resetTimer?.cancel();
    _resetTimer = Timer(const Duration(seconds: 2), () {
      if (!isClosed) {
        emit(const WaveActionState.idle());
      }
    });
  }

  @override
  Future<void> close() {
    _resetTimer?.cancel();
    return super.close();
  }
}
