import 'package:freezed_annotation/freezed_annotation.dart';

part 'waves_event.freezed.dart';

/// Events for the `WavesBloc` that manages wave list streams.
@freezed
sealed class WavesEvent with _$WavesEvent {
  /// Starts listening to received, sent, and mutual wave streams for [userId].
  const factory WavesEvent.started(String userId) = WavesStarted;

  /// Re-subscribes to all wave streams (cancels old, starts new).
  const factory WavesEvent.refreshRequested() = WavesRefreshRequested;
}
