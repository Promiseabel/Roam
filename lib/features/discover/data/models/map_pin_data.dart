import 'package:freezed_annotation/freezed_annotation.dart';

part 'map_pin_data.freezed.dart';
part 'map_pin_data.g.dart';

/// Lightweight data for rendering a map pin on the Discover screen.
///
/// Carries only the fields needed for map display — no full venue data.
@freezed
abstract class MapPinData with _$MapPinData {
  const factory MapPinData({
    required String placeId,
    required String name,
    required double latitude,
    required double longitude,
    @Default(0) int checkInCount,
    @Default(false) bool isEvent,
    String? vibeEmoji,
  }) = _MapPinData;

  factory MapPinData.fromJson(Map<String, dynamic> json) =>
      _$MapPinDataFromJson(json);
}
