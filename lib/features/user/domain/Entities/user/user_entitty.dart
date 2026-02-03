import 'package:project/features/user/domain/Entities/user/sub_entity/adrressEntitty.dart';
import 'package:project/features/user/domain/Entities/user/sub_entity/companyEntitty.dart';

class UserEntitty {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final AdrressEntitty address;

  final CompanyEntitty company;

  UserEntitty({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
    required this.address,
    required this.company,
  });
}



