/// Origin type of a collab — how it was created.
enum CollabOrigin {
  spontaneous('Spontaneous'),
  planned('Planned');

  const CollabOrigin(this.label);

  /// Human-readable display label.
  final String label;
}
