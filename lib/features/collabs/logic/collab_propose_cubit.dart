import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/collabs/data/models/collab_proposal.dart';
import 'package:roam/features/collabs/data/repositories/collab_repository.dart';
import 'package:roam/features/collabs/logic/collab_propose_state.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';

/// Manages the collab proposal form state.
@injectable
class CollabProposeCubit extends Cubit<CollabProposeState> {
  CollabProposeCubit(this._collabRepository)
      : super(const CollabProposeState.initial());

  final CollabRepository _collabRepository;
  static const String _tag = 'CollabProposeCubit';

  /// Submit a collab proposal.
  Future<void> propose({
    required CollabProposal proposal,
    required UserModel currentUser,
  }) async {
    emit(const CollabProposeState.submitting());

    try {
      final collab = await _collabRepository.proposeCollab(
        proposal: proposal,
        currentUser: currentUser,
      );
      emit(CollabProposeState.success(collab));
    } on AppException catch (e) {
      AppLogger.error(
        'Propose collab failed: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(CollabProposeState.error(e.userFriendlyMessage));
    } on Exception catch (e) {
      AppLogger.error('Propose collab failed: $e', tag: _tag, error: e);
      emit(const CollabProposeState.error('Failed to send Collab.'));
    }
  }
}
