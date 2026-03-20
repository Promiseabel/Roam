// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'place_prediction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlacePrediction _$PlacePredictionFromJson(Map<String, dynamic> json) =>
    _PlacePrediction(
      placeId: json['placeId'] as String,
      description: json['description'] as String,
      mainText: json['mainText'] as String?,
      secondaryText: json['secondaryText'] as String?,
    );

Map<String, dynamic> _$PlacePredictionToJson(_PlacePrediction instance) =>
    <String, dynamic>{
      'placeId': instance.placeId,
      'description': instance.description,
      'mainText': instance.mainText,
      'secondaryText': instance.secondaryText,
    };
