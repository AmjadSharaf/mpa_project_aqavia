import '../../../domain/Entities/user/sub_entity/adrressEntitty.dart';
import '../../../domain/Entities/user/sub_entity/geoEntitty.dart';

class Addressmodel extends AdrressEntitty {
  Addressmodel({
    required super.street,
    required super.suite,
    required super.city,
    required super.zipcode,
    required super.geo,
  });

  factory Addressmodel.fromJson(Map<String, dynamic> json) {
    return Addressmodel(
      street: json['street'],
      suite: json['suite'],
      city: json['city'],
      zipcode: json['zipcode'],
      geo: GeoEntitty(lat: json['geo']['lat'], lng: json['geo']['lng']),
    );
  }
}
