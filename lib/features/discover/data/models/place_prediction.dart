import 'package:freezed_annotation/freezed_annotation.dart';

part 'place_prediction.freezed.dart';
part 'place_prediction.g.dart';

/// An autocomplete prediction from the Google Places API.
@freezed
abstract class PlacePrediction with _$PlacePrediction {
  const factory PlacePrediction({
    required String placeId,
    required String description,
    String? mainText,
    String? secondaryText,
  }) = _PlacePrediction;

  factory PlacePrediction.fromJson(Map<String, dynamic> json) =>
      _$PlacePredictionFromJson(json);
}
