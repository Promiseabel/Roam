/// Status of a wave interaction between two users.
enum WaveStatus {
  sent('Sent'),
  mutual('Mutual'),
  expired('Expired'),
  dismissed('Dismissed');

  const WaveStatus(this.label);

  /// Human-readable display label.
  final String label;
}
