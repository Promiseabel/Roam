import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/waves/data/models/wave_model.dart';

part 'wave_action_state.freezed.dart';

/// State for the `WaveActionCubit` that handles individual wave actions
/// (send, dismiss) from the venue detail screen.
@freezed
sealed class WaveActionState with _$WaveActionState {
  const factory WaveActionState.idle() = WaveActionIdle;
  const factory WaveActionState.sending() = WaveActionSending;
  const factory WaveActionState.sent(WaveModel wave) = WaveActionSent;
  const factory WaveActionState.error(String message) = WaveActionError;
}
