/// Type of a chat message within a Collab.
enum MessageType {
  text('text'),
  image('image'),
  system('system'),
  systemWelcome('system_welcome'),
  systemWindDown('system_wind_down'),
  systemInactive('system_inactive'),
  systemPlanNudge('system_plan_nudge');

  const MessageType(this.value);

  /// Firestore string value.
  final String value;

  /// Human-readable display label.
  String get label => switch (this) {
        MessageType.text => 'Text',
        MessageType.image => 'Image',
        MessageType.system => 'System',
        MessageType.systemWelcome => 'Welcome',
        MessageType.systemWindDown => 'Wind Down',
        MessageType.systemInactive => 'Inactive',
        MessageType.systemPlanNudge => 'Plan Nudge',
      };

  /// Whether this is a system-generated message type.
  bool get isSystem => this != text && this != image;

  /// Parse from Firestore string value.
  static MessageType fromValue(String value) {
    return MessageType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => MessageType.text,
    );
  }
}
