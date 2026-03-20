import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/collabs/data/models/collab_model.dart';

part 'collab_detail_state.freezed.dart';

/// State for the single collab detail view (incoming request, confirmed detail).
@freezed
sealed class CollabDetailState with _$CollabDetailState {
  const factory CollabDetailState.loading() = CollabDetailLoading;
  const factory CollabDetailState.loaded(CollabModel collab) =
      CollabDetailLoaded;
  const factory CollabDetailState.confirming() = CollabDetailConfirming;
  const factory CollabDetailState.confirmed(CollabModel collab) =
      CollabDetailConfirmed;
  const factory CollabDetailState.declined() = CollabDetailDeclined;
  const factory CollabDetailState.error(String message) = CollabDetailError;
}
