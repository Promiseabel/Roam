import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/collabs/data/models/collab_model.dart';

part 'collabs_list_state.freezed.dart';

/// State for the collabs list screen.
@freezed
sealed class CollabsListState with _$CollabsListState {
  const factory CollabsListState.initial() = CollabsListInitial;
  const factory CollabsListState.loading() = CollabsListLoading;
  const factory CollabsListState.loaded({
    required List<CollabModel> now,
    required List<CollabModel> planned,
    required List<CollabModel> recent,
    required List<CollabModel> past,
  }) = CollabsListLoaded;
  const factory CollabsListState.error(String message) = CollabsListError;
}
