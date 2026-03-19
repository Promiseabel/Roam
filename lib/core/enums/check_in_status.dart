/// Status of a user's check-in at a venue.
enum CheckInStatus {
  active('Active'),
  expired('Expired'),
  checkedOut('Checked Out');

  const CheckInStatus(this.label);

  /// Human-readable display label.
  final String label;
}
