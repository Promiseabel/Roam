/// Reasons a user can report another user.
enum ReportReason {
  harassment('Harassment'),
  spam('Spam'),
  inappropriateContent('Inappropriate Content'),
  fakeProfile('Fake Profile'),
  other('Other');

  const ReportReason(this.label);

  /// Human-readable display label.
  final String label;
}
