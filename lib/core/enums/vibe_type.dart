/// The current mood/intent a user selects when checking into a venue.
enum VibeType {
  chill('Chill'),
  working('Working'),
  reading('Reading'),
  listening('Listening'),
  social('Social'),
  openToMeet('Open to Meet');

  const VibeType(this.label);

  /// Human-readable display label.
  final String label;
}
