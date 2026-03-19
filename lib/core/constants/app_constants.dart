/// App-wide constants for timeouts, limits, and configuration values.
abstract final class AppConstants {
  static const Duration waveTtl = Duration(hours: 2);
  static const Duration checkInSafetyNetTtl = Duration(hours: 24);
  static const int maxVibes = 4;
  static const int maxEventNameLength = 32;
  static const int maxFirstNameLength = 20;
  static const int maxMessageLength = 2000;
  static const int maxEventAttendees = 50;
  static const Duration proximityCheckInterval = Duration(minutes: 15);
  static const double minEventRadius = 25;
  static const double maxEventRadius = 500;
  static const int maxBioLength = 150;
  static const int maxCollabNoteLength = 280;
  static const List<Duration> eventDurations = [
    Duration(minutes: 30),
    Duration(hours: 1),
    Duration(hours: 2),
    Duration(hours: 4),
  ];
}
