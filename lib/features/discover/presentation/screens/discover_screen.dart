import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/discover/data/models/map_pin_data.dart';
import 'package:roam/features/discover/logic/discover_bloc.dart';
import 'package:roam/features/discover/logic/discover_event.dart';
import 'package:roam/features/discover/logic/discover_state.dart';
import 'package:roam/features/discover/logic/map_controller_cubit.dart';
import 'package:roam/features/discover/presentation/widgets/create_event_fab.dart';
import 'package:roam/features/discover/presentation/widgets/map_legend.dart';
import 'package:roam/features/discover/presentation/widgets/search_bar_widget.dart';
import 'package:roam/features/venue/presentation/sheets/venue_preview_sheet.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/skeleton_layouts/discover_skeleton.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';

/// Default camera position (NYC) when user location is unavailable.
const _defaultLatLng = LatLng(40.7128, -74.0060);
const _defaultZoom = 14.0;

/// Tangerine hue for venue markers (~20 degrees).
const _venueMarkerHue = 20.0;

/// Hot pink hue for event markers (~330 degrees).
const _eventMarkerHue = 330.0;

/// Discover tab -- Map view with venue/event pins, search, FAB.
class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<DiscoverBloc>(
          create: (_) =>
              getIt<DiscoverBloc>()..add(const DiscoverEvent.started()),
        ),
        BlocProvider<MapControllerCubit>(
          create: (_) => getIt<MapControllerCubit>(),
        ),
      ],
      child: const _DiscoverView(),
    );
  }
}

class _DiscoverView extends StatelessWidget {
  const _DiscoverView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<DiscoverBloc, DiscoverState>(
        listenWhen: (prev, curr) =>
            (prev.error != curr.error && curr.error != null) ||
            (prev.selectedVenueId != curr.selectedVenueId &&
                curr.selectedVenueId != null),
        listener: (context, state) {
          if (state.error != null) {
            ErrorSnackbar.show(
              context,
              state.error!,
              onRetry: () => context
                  .read<DiscoverBloc>()
                  .add(const DiscoverEvent.started()),
            );
            // Clear the error so it doesn't re-fire on tab reopen.
            context
                .read<DiscoverBloc>()
                .add(const DiscoverEvent.errorCleared());
          }
          if (state.selectedVenueId != null) {
            unawaited(VenuePreviewSheet.show(context, state.selectedVenueId!));
          }
        },
        // Only rebuild for map-relevant changes, not autocomplete.
        buildWhen: (prev, curr) =>
            prev.isLoading != curr.isLoading ||
            prev.pins != curr.pins ||
            prev.userLat != curr.userLat ||
            prev.userLng != curr.userLng,
        builder: (context, state) {
          if (state.isLoading && state.venues.isEmpty) {
            return const DiscoverSkeleton();
          }
          return _buildMapStack(context, state);
        },
      ),
    );
  }

  Widget _buildMapStack(BuildContext context, DiscoverState state) {
    final markers = _buildMarkers(context, state.pins);
    final initialTarget = (state.userLat != null && state.userLng != null)
        ? LatLng(state.userLat!, state.userLng!)
        : _defaultLatLng;

    return Stack(
      children: [
        // Full-screen map
        _DiscoverMap(
          initialTarget: initialTarget,
          markers: markers,
        ),

        // Search bar at top
        const Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: SearchBarWidget(),
            ),
          ),
        ),

        // Map legend below search bar
        const Positioned(
          top: 0,
          left: 16,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.only(top: 64),
              child: MapLegend(),
            ),
          ),
        ),

        // FAB at bottom-right
        const Positioned(
          bottom: 24,
          right: 16,
          child: CreateEventFab(),
        ),
      ],
    ).animate().fadeIn(duration: 300.ms);
  }

  Set<Marker> _buildMarkers(BuildContext context, List<MapPinData> pins) {
    return pins.map((pin) {
      final hue = pin.isEvent ? _eventMarkerHue : _venueMarkerHue;
      return Marker(
        markerId: MarkerId(pin.placeId),
        position: LatLng(pin.latitude, pin.longitude),
        icon: BitmapDescriptor.defaultMarkerWithHue(hue),
        infoWindow: InfoWindow(title: pin.name),
        onTap: () {
          if (!context.mounted) return;
          context
              .read<DiscoverBloc>()
              .add(DiscoverEvent.venueSelected(pin.placeId));
        },
      );
    }).toSet();
  }
}

/// The Google Map widget, extracted to manage the controller and style loading.
class _DiscoverMap extends StatefulWidget {
  const _DiscoverMap({
    required this.initialTarget,
    required this.markers,
  });

  final LatLng initialTarget;
  final Set<Marker> markers;

  @override
  State<_DiscoverMap> createState() => _DiscoverMapState();
}

class _DiscoverMapState extends State<_DiscoverMap> {
  String? _mapStyle;

  @override
  void initState() {
    super.initState();
    unawaited(_loadMapStyle());
  }

  Future<void> _loadMapStyle() async {
    try {
      final style = await rootBundle.loadString('assets/map_style_dark.json');
      if (mounted) {
        setState(() => _mapStyle = style);
      }
    } on Exception catch (e) {
      AppLogger.warning(
        'Failed to load map style, using default: $e',
        tag: 'DiscoverMap',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      key: const ValueKey('map_view'),
      initialCameraPosition: CameraPosition(
        target: widget.initialTarget,
        zoom: _defaultZoom,
      ),
      style: _mapStyle,
      markers: widget.markers,
      zoomControlsEnabled: false,
      mapToolbarEnabled: false,
      compassEnabled: false,
      onMapCreated: (controller) {
        context.read<MapControllerCubit>().setController(controller);
      },
      onCameraMove: (position) {
        context.read<MapControllerCubit>().onCameraMove(position);
      },
      onCameraIdle: () async {
        if (!context.mounted) return;
        // Skip bounds query if user location hasn't loaded yet.
        final bloc = context.read<DiscoverBloc>();
        if (bloc.state.userLat == null) return;

        final cubit = context.read<MapControllerCubit>();
        final bounds = await cubit.getVisibleRegion();
        if (bounds != null && context.mounted) {
          bloc.add(DiscoverEvent.mapMoved(bounds: bounds));
        }
      },
    );
  }
}
