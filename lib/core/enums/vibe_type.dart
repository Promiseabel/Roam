/// The mood/intent a user selects at check-in or during onboarding.
///
/// Venue vibes (chill, working, reading, listening, social, openToMeet) are
/// used at check-in. Profile vibes (building, sprinting, coffee, etc.) are
/// selected during onboarding and shown on the user's profile.
enum VibeType {
  // ── Venue vibes (check-in) ──────────────────────────────────────────────
  chill('Chill'),
  working('Working'),
  reading('Reading'),
  listening('Listening'),
  social('Social'),
  openToMeet('Open to Meet'),

  // ── Profile vibes (onboarding) ──────────────────────────────────────────
  building('Building'),
  sprinting('Sprinting'),
  coffee('Coffee'),
  music('Music'),
  running('Running'),
  foodie('Foodie'),
  gaming('Gaming'),
  creative('Creative');

  const VibeType(this.label);

  /// Human-readable display label.
  final String label;

  /// Profile vibes available for onboarding selection (PRD 4.8).
  static const List<VibeType> profileVibes = [
    building,
    sprinting,
    coffee,
    openToMeet,
    music,
    reading,
    running,
    foodie,
    gaming,
    creative,
  ];

  /// Venue vibes available for check-in selection.
  static const List<VibeType> venueVibes = [
    chill,
    working,
    reading,
    listening,
    social,
    openToMeet,
  ];
}
