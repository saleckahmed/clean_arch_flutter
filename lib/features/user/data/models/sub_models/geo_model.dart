import 'package:clean_arch/core/constants/api_keys.dart';
import 'package:clean_arch/features/user/domain/entities/sub_entities/geo_entity.dart';

class GeoModel extends GeoEntity {
  GeoModel({required super.lat, required super.lng});

  factory GeoModel.fromJson(Map<String, dynamic> json) {
    return GeoModel(lat: json[ApiKeys.lat], lng: json[ApiKeys.lng]);
  }
  Map<String, dynamic> toJson() {
    return {ApiKeys.lat: lat, ApiKeys.lng: lng};
  }
}
