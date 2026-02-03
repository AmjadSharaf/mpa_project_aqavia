import 'package:project/features/user/data/Model/Hive/user_hive_model.dart';
import 'package:project/features/user/data/Model/sub_model/addressModel.dart';
import 'package:project/features/user/data/Model/sub_model/companyModel.dart';
import 'package:project/features/user/data/Model/sub_model/geoModel.dart';
import 'package:project/features/user/data/Model/user_model.dart';

class UserMapper {
  static UserHiveModel toHive(UserModel model) {
    return UserHiveModel(
      id: model.id,
      name: model.name,
      username: model.username,
      email: model.email,
      phone: model.phone,
      website: model.website,
      lat: double.parse(model.address.geo.lat),
      lng: double.parse(model.address.geo.lng),
    );
  }

  static UserModel fromHive(UserHiveModel hive) {
    return UserModel(
      id: hive.id,
      name: hive.name,
      username: hive.username,
      email: hive.email,
      phone: hive.phone,
      website: hive.website,
      address: Addressmodel(
        street: '',
        suite: '',
        city: '',
        zipcode: '',
        geo: Geomodel(lat: hive.lat.toString(), lng: hive.lng.toString()),
      ),
      company: Companymodel(name: '', catchPhrase: '', bs: ''),
    );
  }
}
