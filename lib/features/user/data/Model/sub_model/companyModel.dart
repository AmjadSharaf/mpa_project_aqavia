import 'package:project/features/user/domain/Entities/user/sub_entity/companyEntitty.dart';

class Companymodel extends CompanyEntitty {
  Companymodel({
    required super.bs,
    required super.catchPhrase,
    required super.name,
  });
  factory Companymodel.fromJson(Map<String, dynamic> json) {
    return Companymodel(
      bs: json['bs'],
      catchPhrase: json['catchPhrase'],
      name: json['name'],
    );
  }


  Map<String, dynamic> toJson() {
    return {
      'bs': bs,
      'catchPhrase': catchPhrase,
      'name': name,
    };
  }
}
