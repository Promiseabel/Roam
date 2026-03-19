/// Visibility setting for user-created events.
enum EventVisibility {
  public('Public'),
  linkOnly('Link Only');

  const EventVisibility(this.label);

  /// Human-readable display label.
  final String label;
}
