import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/events/data/models/event_model.dart';

part 'event_create_state.freezed.dart';

/// State for the event creation form.
@freezed
sealed class EventCreateState with _$EventCreateState {
  const factory EventCreateState.initial() = EventCreateInitial;
  const factory EventCreateState.submitting() = EventCreateSubmitting;
  const factory EventCreateState.success(EventModel event) =
      EventCreateSuccess;
  const factory EventCreateState.error(String message) = EventCreateError;
}
