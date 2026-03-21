import 'package:freezed_annotation/freezed_annotation.dart';

part 'call_state.freezed.dart';

/// State for the in-call experience.
@freezed
sealed class CallState with _$CallState {
  const factory CallState.idle() = CallIdle;
  const factory CallState.connecting() = CallConnecting;
  const factory CallState.inCall({
    required String partnerName,
    required bool isVideo,
    required int durationSeconds,
    required bool isMuted,
    required bool isSpeakerOn,
    required bool isCameraOn,
    int? remoteUid,
  }) = CallInCall;
  const factory CallState.ended() = CallEnded;
  const factory CallState.error(String message) = CallError;
}
