import 'package:freezed_annotation/freezed_annotation.dart';

part 'collab_proposal.freezed.dart';
part 'collab_proposal.g.dart';

/// Data required to propose a new collab.
@freezed
abstract class CollabProposal with _$CollabProposal {
  const factory CollabProposal({
    required String toUserId,
    required String waveId,
    required String where,
    required String when,
    required String format,
    String? note,
    String? parentCollabId,
  }) = _CollabProposal;

  factory CollabProposal.fromJson(Map<String, dynamic> json) =>
      _$CollabProposalFromJson(json);
}
