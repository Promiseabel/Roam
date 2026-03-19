/// Types of notifications the app can send.
enum NotificationType {
  waveReceived('Wave Received'),
  mutualWave('Mutual Wave'),
  collabRequest('Collab Request'),
  collabConfirmed('Collab Confirmed'),
  collabReminder('Collab Reminder'),
  newMessage('New Message'),
  eventStartingSoon('Event Starting Soon');

  const NotificationType(this.label);

  /// Human-readable display label.
  final String label;
}
