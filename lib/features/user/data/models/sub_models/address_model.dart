import 'package:clean_arch/core/constants/api_keys.dart';
import 'package:clean_arch/features/user/domain/entities/sub_entities/address_entity.dart';

class AddressModel extends AddressEntity {
  AddressModel(
    super.geo, {
    required super.street,
    required super.suite,
    required super.city,
    required super.zipcode,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      json[ApiKeys.geo],
      street: json[ApiKeys.street],
      suite: json[ApiKeys.suite],
      city: json[ApiKeys.city],
      zipcode: json[ApiKeys.zipcode],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      ApiKeys.geo: geo,
      ApiKeys.street: street,
      ApiKeys.suite: suite,
      ApiKeys.city: city,
      ApiKeys.zipcode: zipcode,
    };
  }
}
