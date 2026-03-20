import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/collabs/data/repositories/collab_repository.dart';
import 'package:roam/features/collabs/logic/collab_detail_state.dart';

/// Manages the state for a single collab detail view.
///
/// Handles loading a collab, confirming it, and declining it.
@injectable
class CollabDetailCubit extends Cubit<CollabDetailState> {
  CollabDetailCubit(this._collabRepository)
      : super(const CollabDetailState.loading());

  final CollabRepository _collabRepository;
  static const String _tag = 'CollabDetailCubit';

  /// Load a collab by ID.
  Future<void> load(String collabId) async {
    emit(const CollabDetailState.loading());

    try {
      final collab = await _collabRepository.getCollabById(collabId);
      emit(CollabDetailState.loaded(collab));
    } on AppException catch (e) {
      AppLogger.error(
        'Load collab failed: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(CollabDetailState.error(e.userFriendlyMessage));
    } on Exception catch (e) {
      AppLogger.error('Load collab failed: $e', tag: _tag, error: e);
      emit(const CollabDetailState.error('Failed to load Collab.'));
    }
  }

  /// Confirm the collab (recipient accepts).
  Future<void> confirm(String collabId) async {
    emit(const CollabDetailState.confirming());

    try {
      await _collabRepository.confirmCollab(collabId);
      final collab = await _collabRepository.getCollabById(collabId);
      emit(CollabDetailState.confirmed(collab));
    } on AppException catch (e) {
      AppLogger.error(
        'Confirm collab failed: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(CollabDetailState.error(e.userFriendlyMessage));
    } on Exception catch (e) {
      AppLogger.error('Confirm collab failed: $e', tag: _tag, error: e);
      emit(const CollabDetailState.error('Failed to confirm Collab.'));
    }
  }

  /// Decline the collab ("I can't make it").
  Future<void> decline(String collabId) async {
    try {
      await _collabRepository.declineCollab(collabId);
      emit(const CollabDetailState.declined());
    } on AppException catch (e) {
      AppLogger.error(
        'Decline collab failed: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(CollabDetailState.error(e.userFriendlyMessage));
    } on Exception catch (e) {
      AppLogger.error('Decline collab failed: $e', tag: _tag, error: e);
      emit(const CollabDetailState.error('Failed to decline Collab.'));
    }
  }
}
