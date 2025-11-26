import 'package:clean_arch/core/constants/api_keys.dart';
import 'package:clean_arch/features/user/data/models/sub_models/address_model.dart';
import 'package:clean_arch/features/user/data/models/sub_models/company_model.dart';
import 'package:clean_arch/features/user/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  final int id;
  final String username;
  final String website;
  final CompanyModel company;
  UserModel(
    this.id,
    this.username,
    this.website,
    this.company, {
    required super.name,
    required super.email,
    required super.phone,
    required super.address,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      json[ApiKeys.id],
      json[ApiKeys.username],
      json[ApiKeys.website],
      CompanyModel.fromJson(json[ApiKeys.company]),
      name: json[ApiKeys.name],
      email: json[ApiKeys.email],
      phone: json[ApiKeys.phone],
      address: AddressModel.fromJson(json[ApiKeys.address]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      ApiKeys.id: id,
      ApiKeys.username: username,
      ApiKeys.website: website,
      ApiKeys.company: company,
      ApiKeys.name: name,
      ApiKeys.email: email,
      ApiKeys.phone: phone,
      ApiKeys.address: address,
    };
  }
}
