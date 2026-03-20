import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/enums/vibe_type.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/check_in/data/repositories/check_in_repository.dart';

/// Manages vibe selection for venue check-in.
///
/// State is nullable [VibeType] — null means no vibe selected.
/// When a checkInId is provided, persists the change to Firestore.
@injectable
class VibePickerCubit extends Cubit<VibeType?> {
  VibePickerCubit(this._checkInRepository) : super(null);

  final CheckInRepository _checkInRepository;

  static const String _tag = 'VibePickerCubit';

  /// Selects a vibe. If [checkInId] is provided, updates Firestore.
  Future<void> selectVibe(VibeType vibe, {String? checkInId}) async {
    emit(vibe);

    if (checkInId != null) {
      try {
        await _checkInRepository.updateVibe(checkInId, vibe.name);
      } on Exception catch (e) {
        AppLogger.error(
          'Failed to update vibe in Firestore: $e',
          tag: _tag,
          error: e,
        );
        // Vibe is already set optimistically in the UI.
      }
    }
  }

  /// Clears the selected vibe.
  void clearVibe() => emit(null);
}
