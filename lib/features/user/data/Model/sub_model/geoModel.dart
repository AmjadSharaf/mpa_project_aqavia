import 'package:project/features/user/domain/Entities/user/sub_entity/geoEntitty.dart';


class Geomodel extends GeoEntitty {
  Geomodel({required super.lat, required super.lng});


  factory Geomodel.fromJson(Map<String, dynamic> json) {
    return Geomodel(
      lat: json['lat'],
      lng: json['lng'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lng': lng,
    };
  }
}