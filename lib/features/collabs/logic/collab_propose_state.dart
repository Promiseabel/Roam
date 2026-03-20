import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/collabs/data/models/collab_model.dart';

part 'collab_propose_state.freezed.dart';

/// State for the collab proposal form.
@freezed
sealed class CollabProposeState with _$CollabProposeState {
  const factory CollabProposeState.initial() = CollabProposeInitial;
  const factory CollabProposeState.submitting() = CollabProposeSubmitting;
  const factory CollabProposeState.success(CollabModel collab) =
      CollabProposeSuccess;
  const factory CollabProposeState.error(String message) = CollabProposeError;
}
