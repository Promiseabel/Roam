import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/events/data/models/event_create_params.dart';
import 'package:roam/features/events/data/repositories/event_repository.dart';
import 'package:roam/features/events/logic/event_create_state.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';

/// Manages the event creation form submission.
@injectable
class EventCreateCubit extends Cubit<EventCreateState> {
  EventCreateCubit(this._eventRepository)
      : super(const EventCreateState.initial());

  final EventRepository _eventRepository;
  static const String _tag = 'EventCreateCubit';

  /// Validate and submit an event creation request.
  Future<void> createEvent({
    required EventCreateParams params,
    required UserModel currentUser,
  }) async {
    // Validation
    if (params.name.trim().isEmpty) {
      emit(const EventCreateState.error('Event name is required.'));
      return;
    }

    if (params.name.trim().length > 32) {
      emit(
        const EventCreateState.error(
          'Event name must be 32 characters or less.',
        ),
      );
      return;
    }

    if (params.vibe.isEmpty) {
      emit(const EventCreateState.error('Please select a vibe.'));
      return;
    }

    emit(const EventCreateState.submitting());

    try {
      final event = await _eventRepository.createEvent(params, currentUser);
      emit(EventCreateState.success(event));
    } on AppException catch (e) {
      AppLogger.error(
        'Create event failed: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(EventCreateState.error(e.userFriendlyMessage));
    } on Exception catch (e) {
      AppLogger.error('Create event failed: $e', tag: _tag, error: e);
      emit(const EventCreateState.error('Failed to create event.'));
    }
  }
}
