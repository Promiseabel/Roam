import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'report_model.freezed.dart';
part 'report_model.g.dart';

/// A user report submitted by the current user.
///
/// Stored in the top-level `reports` collection.
@freezed
abstract class ReportModel with _$ReportModel {
  const factory ReportModel({
    required String id,
    required String reporterId,
    required String reportedUserId,
    required String category,
    required DateTime createdAt,
    String? description,
    @Default('pending') String status,
  }) = _ReportModel;

  factory ReportModel.fromJson(Map<String, dynamic> json) =>
      _$ReportModelFromJson(json);
}

/// Firestore conversion extensions for [ReportModel].
extension ReportModelFirestore on ReportModel {
  /// Creates a [ReportModel] from a Firestore [DocumentSnapshot].
  static ReportModel fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data()!;
    return ReportModel(
      id: doc.id,
      reporterId: data['reporterId'] as String? ?? '',
      reportedUserId: data['reportedUserId'] as String? ?? '',
      category: data['category'] as String? ?? '',
      description: data['description'] as String?,
      status: data['status'] as String? ?? 'pending',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  /// Converts this model to a Firestore-compatible map for document creation.
  ///
  /// Uses server timestamps for `createdAt`.
  Map<String, dynamic> toCreateMap() {
    return {
      'reporterId': reporterId,
      'reportedUserId': reportedUserId,
      'category': category,
      'description': description,
      'status': status,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
