import 'package:freezed_annotation/freezed_annotation.dart';

part 'venue_preview.freezed.dart';
part 'venue_preview.g.dart';

/// Preview data shown in the venue bottom sheet on the Discover screen.
@freezed
abstract class VenuePreview with _$VenuePreview {
  const factory VenuePreview({
    required String placeId,
    required String name,
    required String address,
    double? distance,
    @Default(0) int checkInCount,
    @Default(false) bool hasActiveEvent,
    String? photoUrl,
  }) = _VenuePreview;

  factory VenuePreview.fromJson(Map<String, dynamic> json) =>
      _$VenuePreviewFromJson(json);
}
