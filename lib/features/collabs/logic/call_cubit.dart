import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/services/call_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/collabs/logic/call_state.dart';

/// Manages call state for voice/video calls within collabs.
///
/// Delegates to [CallService] for Agora engine operations and
/// maintains a duration timer while in-call.
@injectable
class CallCubit extends Cubit<CallState> {
  CallCubit(this._callService) : super(const CallState.idle());

  final CallService _callService;
  static const String _tag = 'CallCubit';

  Timer? _durationTimer;
  StreamSubscription<int>? _remoteJoinSub;
  StreamSubscription<int>? _remoteLeftSub;

  /// Starts a voice or video call for the given collab.
  Future<void> startCall({
    required String collabId,
    required bool isVideo,
    required String partnerName,
  }) async {
    emit(const CallState.connecting());

    try {
      await _callService.startCall(collabId: collabId, isVideo: isVideo);

      emit(
        CallState.inCall(
          partnerName: partnerName,
          isVideo: isVideo,
          durationSeconds: 0,
          isMuted: false,
          isSpeakerOn: true,
          isCameraOn: isVideo,
        ),
      );

      // Start duration timer
      _durationTimer = Timer.periodic(
        const Duration(seconds: 1),
        (_) => _incrementDuration(),
      );

      // Listen for remote user events
      _remoteJoinSub = _callService.onRemoteUserJoined.listen((uid) {
        final current = state;
        if (current is CallInCall) {
          emit(current.copyWith(remoteUid: uid));
        }
      });

      _remoteLeftSub = _callService.onRemoteUserLeft.listen((uid) {
        final current = state;
        if (current is CallInCall && current.remoteUid == uid) {
          emit(current.copyWith(remoteUid: null));
        }
      });
    } on Exception catch (e) {
      AppLogger.error('Start call failed: $e', tag: _tag, error: e);
      emit(CallState.error('Failed to start call: $e'));
    }
  }

  /// Ends the current call.
  Future<void> endCall() async {
    _stopTimer();
    await _cancelSubscriptions();

    try {
      await _callService.endCall();
    } on Exception catch (e) {
      AppLogger.error('End call failed: $e', tag: _tag, error: e);
    }

    emit(const CallState.ended());
  }

  /// Toggles microphone mute.
  Future<void> toggleMute() async {
    final current = state;
    if (current is! CallInCall) return;

    final isMuted = await _callService.toggleMute();
    emit(current.copyWith(isMuted: isMuted));
  }

  /// Toggles speakerphone.
  Future<void> toggleSpeaker() async {
    final current = state;
    if (current is! CallInCall) return;

    final isSpeakerOn = await _callService.toggleSpeaker();
    emit(current.copyWith(isSpeakerOn: isSpeakerOn));
  }

  /// Toggles camera on/off.
  Future<void> toggleCamera() async {
    final current = state;
    if (current is! CallInCall) return;

    final isCameraOn = await _callService.toggleCamera();
    emit(current.copyWith(isCameraOn: isCameraOn));
  }

  void _incrementDuration() {
    final current = state;
    if (current is CallInCall) {
      emit(current.copyWith(durationSeconds: current.durationSeconds + 1));
    }
  }

  void _stopTimer() {
    _durationTimer?.cancel();
    _durationTimer = null;
  }

  Future<void> _cancelSubscriptions() async {
    await _remoteJoinSub?.cancel();
    _remoteJoinSub = null;
    await _remoteLeftSub?.cancel();
    _remoteLeftSub = null;
  }

  @override
  Future<void> close() async {
    _stopTimer();
    await _cancelSubscriptions();
    return super.close();
  }
}
