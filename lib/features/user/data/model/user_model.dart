import 'package:vc_task/core/databases/api/end_point.dart';
import 'package:vc_task/features/user/data/model/sub_model/address_model.dart';
import 'package:vc_task/features/user/data/model/sub_model/company_model.dart';
import 'package:vc_task/features/user/domain/entity/entity.dart';

class UserModel extends UserEntity {
  final int id;
  final String phone;
  final String username;
  final String website;
  final AddressModel address;
  final CompanyModel company;



  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json[ApiKey.id],
      name: json[ApiKey.name],
      phone: json[ApiKey.phone],
      email: json[ApiKey.email],
      username: json[ApiKey.username],
      website: json[ApiKey.website],
      address: AddressModel.fromJson(json[ApiKey.address]),
      company: CompanyModel.fromJson(json[ApiKey.company]),
    );
  }

  UserModel({required super.name, required super.email, required this.id, required this.phone, required this.username, required this.website, required this.address, required this.company});

  Map<String, dynamic> toJson() {
    return {
      ApiKey.id: id,
      ApiKey.name: name,
      ApiKey.email: email,
      ApiKey.phone: phone,
      ApiKey.username: username,
      ApiKey.website: website,
      ApiKey.company: company,
      ApiKey.address: address,
    };
  }
}
