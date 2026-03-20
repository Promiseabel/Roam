import 'package:bloc/bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/utils/app_logger.dart';

/// Holds the [GoogleMapController] reference and provides camera animation
/// helpers for the Discover map screen.
@injectable
class MapControllerCubit extends Cubit<CameraPosition> {
  MapControllerCubit()
      : super(
          const CameraPosition(target: LatLng(0, 0), zoom: 14),
        );

  static const String _tag = 'MapControllerCubit';

  GoogleMapController? _controller;

  /// Stores the map controller once the map is created.
  void setController(GoogleMapController controller) {
    _controller = controller;
    AppLogger.debug('GoogleMapController set', tag: _tag);
  }

  /// Returns the visible region bounds, or `null` if the controller is not set.
  Future<LatLngBounds?> getVisibleRegion() async {
    return _controller?.getVisibleRegion();
  }

  /// Animates the camera to the given [position] at the specified [zoom].
  Future<void> animateToPosition(LatLng position, {double zoom = 15}) async {
    await _controller?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: position, zoom: zoom),
      ),
    );
  }

  /// Animates the camera to fit the given [bounds] with optional [padding].
  Future<void> animateToBounds(
    LatLngBounds bounds, {
    double padding = 64,
  }) async {
    await _controller?.animateCamera(
      CameraUpdate.newLatLngBounds(bounds, padding),
    );
  }

  /// Called when the camera moves — updates the current position state.
  void onCameraMove(CameraPosition position) {
    emit(position);
  }

  @override
  Future<void> close() {
    _controller?.dispose();
    _controller = null;
    return super.close();
  }
}
