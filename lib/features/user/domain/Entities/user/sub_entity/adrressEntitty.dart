import 'package:project/features/user/domain/Entities/user/sub_entity/geoEntitty.dart';

class AdrressEntitty {
  final String street;
  final String suite;
  final String city;
  final String zipcode;
  final GeoEntitty geo;

  AdrressEntitty({
    required this.street,
    required this.suite,
    required this.city,
    required this.zipcode,
    required this.geo,
  });
}