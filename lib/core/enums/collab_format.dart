/// Format/type of a collab meetup: in person or virtual.
enum CollabFormat {
  inPerson('In Person'),
  virtual('Virtual');

  const CollabFormat(this.label);

  /// Human-readable display label.
  final String label;
}
