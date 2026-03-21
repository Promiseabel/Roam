import 'dart:convert';

import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/onboarding/data/repositories/auth_repository.dart';
import 'package:roam/features/privacy/logic/privacy_state.dart';

/// Manages privacy settings: who can wave at the user.
///
/// Privacy filter is stored as a list of vibe strings on the user document.
/// Empty list = everyone can wave. Non-empty list = only matching vibes.
@injectable
class PrivacyCubit extends HydratedCubit<PrivacyState> {
  PrivacyCubit(this._authRepository) : super(const PrivacyState.initial());

  final AuthRepository _authRepository;

  static const String _tag = 'PrivacyCubit';

  /// Loads privacy settings from the current user's profile.
  Future<void> load() async {
    emit(const PrivacyState.loading());

    try {
      final user = await _authRepository.getCurrentUser();
      if (user == null) {
        emit(const PrivacyState.error('Not signed in.'));
        return;
      }

      final filter = user.privacyFilter;
      if (filter.isEmpty) {
        emit(
          const PrivacyState.loaded(
            waveFilter: 'everyone',
            allowedVibes: [],
          ),
        );
      } else {
        emit(
          PrivacyState.loaded(
            waveFilter: 'vibeMatchOnly',
            allowedVibes: List<String>.from(filter),
          ),
        );
      }
    } on AppException catch (e) {
      AppLogger.error(
        'PrivacyCubit.load failed: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(PrivacyState.error(e.userFriendlyMessage));
    }
  }

  /// Extracts current filter and vibes from a loaded or saving state.
  ({String waveFilter, List<String> allowedVibes})? _currentValues() {
    return state.maybeWhen(
      loaded: (waveFilter, allowedVibes) =>
          (waveFilter: waveFilter, allowedVibes: allowedVibes),
      saving: (waveFilter, allowedVibes) =>
          (waveFilter: waveFilter, allowedVibes: allowedVibes),
      orElse: () => null,
    );
  }

  /// Sets the wave filter mode ('everyone' or 'vibeMatchOnly').
  Future<void> setWaveFilter(String mode) async {
    final current = _currentValues();
    final vibes = current?.allowedVibes ?? [];

    emit(PrivacyState.loaded(waveFilter: mode, allowedVibes: vibes));
    await _save(mode, vibes);
  }

  /// Toggles a vibe in the allowed vibes list.
  Future<void> toggleAllowedVibe(String vibe) async {
    final current = _currentValues();
    if (current == null) return;

    final vibes = List<String>.from(current.allowedVibes);
    if (vibes.contains(vibe)) {
      vibes.remove(vibe);
    } else {
      vibes.add(vibe);
    }

    emit(
      PrivacyState.loaded(
        waveFilter: current.waveFilter,
        allowedVibes: vibes,
      ),
    );
    await _save(current.waveFilter, vibes);
  }

  /// Persists the privacy filter to Firestore.
  Future<void> _save(String waveFilter, List<String> allowedVibes) async {
    try {
      final privacyFilter =
          waveFilter == 'everyone' ? <String>[] : allowedVibes;

      await _authRepository.updateCurrentUser({
        'privacyFilter': privacyFilter,
      });

      AppLogger.info(
        'Privacy filter saved: $waveFilter, vibes: $allowedVibes',
        tag: _tag,
      );
    } on AppException catch (e) {
      AppLogger.error(
        'PrivacyCubit._save failed: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(PrivacyState.error(e.userFriendlyMessage));
    }
  }

  // ── HydratedCubit serialization ──────────────────────────────────────────

  @override
  PrivacyState? fromJson(Map<String, dynamic> json) {
    try {
      final type = json['type'] as String?;
      if (type == 'loaded') {
        return PrivacyState.loaded(
          waveFilter: json['waveFilter'] as String? ?? 'everyone',
          allowedVibes: (jsonDecode(json['allowedVibes'] as String? ?? '[]')
                  as List<dynamic>)
              .cast<String>(),
        );
      }
    } on Exception catch (e) {
      AppLogger.error(
        'PrivacyCubit.fromJson failed: $e',
        tag: _tag,
        error: e,
      );
    }
    return null;
  }

  @override
  Map<String, dynamic>? toJson(PrivacyState state) {
    return state.maybeWhen(
      loaded: (waveFilter, allowedVibes) => {
        'type': 'loaded',
        'waveFilter': waveFilter,
        'allowedVibes': jsonEncode(allowedVibes),
      },
      orElse: () => null,
    );
  }
}
