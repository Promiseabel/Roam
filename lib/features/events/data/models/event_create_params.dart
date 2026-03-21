import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_create_params.freezed.dart';
part 'event_create_params.g.dart';

/// Parameters for creating a new event.
@freezed
abstract class EventCreateParams with _$EventCreateParams {
  const factory EventCreateParams({
    required String name,
    required String vibe,
    required int durationMinutes,
    required double radius,
    required String visibility,
    String? venueId,
    String? venueName,
    String? description,
  }) = _EventCreateParams;

  factory EventCreateParams.fromJson(Map<String, dynamic> json) =>
      _$EventCreateParamsFromJson(json);
}
