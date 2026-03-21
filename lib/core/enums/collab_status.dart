/// Status of a collab (meetup proposal) between two users.
enum CollabStatus {
  pending('Pending'),
  confirmed('Confirmed'),
  active('Active'),
  inactive('Inactive'),
  completed('Completed'),
  declined('Declined'),
  cancelled('Cancelled');

  const CollabStatus(this.label);

  /// Human-readable display label.
  final String label;
}
