import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/waves/data/models/wave_model.dart';

part 'waves_state.freezed.dart';

/// State for the `WavesBloc` that manages wave list streams.
@freezed
sealed class WavesState with _$WavesState {
  const factory WavesState.initial() = WavesInitial;
  const factory WavesState.loading() = WavesLoading;
  const factory WavesState.loaded({
    required List<WaveModel> received,
    required List<WaveModel> sent,
    required List<WaveModel> mutual,
  }) = WavesLoaded;
  const factory WavesState.error(String message) = WavesError;
}
