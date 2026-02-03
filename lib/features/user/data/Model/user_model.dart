import 'package:project/features/user/domain/Entities/user/user_entitty.dart';

import '../../domain/Entities/user/sub_entity/adrressEntitty.dart';
import '../../domain/Entities/user/sub_entity/companyEntitty.dart';
import '../../domain/Entities/user/sub_entity/geoEntitty.dart';

class UserModel extends UserEntitty {
  UserModel({
    required super.id,
    required super.name,
    required super.username,
    required super.email,
    required super.phone,
    required super.website,
    required super.address,
    required super.company,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      username: json['username'],
      email: json['email'],
      phone: json['phone'],
      website: json['website'],
      address: AdrressEntitty(
        street: json['address']['street'],
        suite: json['address']['suite'],
        city: json['address']['city'],
        zipcode: json['address']['zipcode'],
        geo: GeoEntitty(
          lat: json['address']['geo']['lat'],
          lng: json['address']['geo']['lng'],
        ),
      ),
      company: CompanyEntitty(
        name: json['company']['name'],
        catchPhrase: json['company']['catchPhrase'],
        bs: json['company']['bs'],
      ),
    );
  }

  Map<String , dynamic> toJson() {
    return {
      'id': id,
      'name':name,
      'username':username,
      'email':email,
      'phone':phone,
      'website':website,
      'address':{
        'street':address.street,
        'suite':address.suite,
        'city':address.city,
        'zipcode':address.zipcode,
        'geo':{
          'lat':address.geo.lat,
          'lng':address.geo.lng,
        },
      },
    
   'company':{
        'name':company.name,
        'catchPhrase':company.catchPhrase,
        'bs':company.bs,
      },
    };
  }
}