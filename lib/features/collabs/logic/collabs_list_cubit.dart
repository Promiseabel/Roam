import 'dart:async' show StreamSubscription, unawaited;
import 'dart:convert';

import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/collabs/data/models/collab_model.dart';
import 'package:roam/features/collabs/data/repositories/collab_repository.dart';
import 'package:roam/features/collabs/logic/collabs_list_state.dart';

/// Manages the list of collabs for the current user.
///
/// Uses [HydratedCubit] to persist the collab list for offline-first UX.
/// Subscribes to a real-time Firestore stream partitioned by status.
@injectable
class CollabsListCubit extends HydratedCubit<CollabsListState> {
  CollabsListCubit(this._collabRepository)
      : super(const CollabsListState.initial());

  final CollabRepository _collabRepository;
  static const String _tag = 'CollabsListCubit';
  StreamSubscription<List<CollabModel>>? _subscription;

  /// Start listening to collab updates for the given user.
  void start(String userId) {
    if (userId.isEmpty) return;

    emit(const CollabsListState.loading());

    unawaited(_subscription?.cancel());
    _subscription = _collabRepository.getCollabsForUser(userId).listen(
      (collabs) {
        final now = collabs
            .where((c) => c.isSpontaneous && c.isActive)
            .toList();
        final planned = collabs
            .where((c) =>
                c.isPlanned &&
                (c.isPending || c.isConfirmed || c.isActive),)
            .toList();
        final recent = collabs.where((c) => c.isInactive).toList();
        final past = collabs.where((c) => c.isDone).toList();

        emit(CollabsListState.loaded(
          now: now,
          planned: planned,
          recent: recent,
          past: past,
        ),);
      },
      onError: (Object error) {
        AppLogger.error('Collab stream error: $error', tag: _tag, error: error);
        final message = error is AppException
            ? error.userFriendlyMessage
            : 'Failed to load collabs.';
        emit(CollabsListState.error(message));
      },
    );
  }

  // ── HydratedCubit serialization ────────────────────────────────────────

  @override
  CollabsListState? fromJson(Map<String, dynamic> json) {
    try {
      final type = json['type'] as String?;
      if (type == 'loaded') {
        final now = _deserializeList(json['now'] as String?);
        final planned = _deserializeList(json['planned'] as String?);
        final recent = _deserializeList(json['recent'] as String?);
        final past = _deserializeList(json['past'] as String?);
        return CollabsListState.loaded(
          now: now,
          planned: planned,
          recent: recent,
          past: past,
        );
      }
    } on Exception catch (e) {
      AppLogger.error(
        'CollabsListCubit.fromJson failed: $e',
        tag: _tag,
        error: e,
      );
    }
    return null;
  }

  @override
  Map<String, dynamic>? toJson(CollabsListState state) {
    return state.maybeWhen(
      loaded: (now, planned, recent, past) => {
            'type': 'loaded',
            'now': jsonEncode(now.map((c) => c.toJson()).toList()),
            'planned': jsonEncode(planned.map((c) => c.toJson()).toList()),
            'recent': jsonEncode(recent.map((c) => c.toJson()).toList()),
            'past': jsonEncode(past.map((c) => c.toJson()).toList()),
          },
      orElse: () => null,
    );
  }

  List<CollabModel> _deserializeList(String? encoded) {
    if (encoded == null) return [];
    final list = jsonDecode(encoded) as List<dynamic>;
    return list
        .map((e) => CollabModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
