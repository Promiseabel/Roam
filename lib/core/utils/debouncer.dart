import 'dart:async';

/// Timer-based debouncer for delaying actions like search input.
class Debouncer {
  Debouncer({this.duration = const Duration(milliseconds: 300)});

  final Duration duration;
  Timer? _timer;

  /// Runs [action] after [duration] has elapsed without another call.
  void run(void Function() action) {
    _timer?.cancel();
    _timer = Timer(duration, action);
  }

  /// Cancels any pending debounced action.
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  /// Cleans up the timer. Call when the owner is disposed.
  void dispose() {
    _timer?.cancel();
    _timer = null;
  }
}
