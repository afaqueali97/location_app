
import 'package:rsu_mobile/local_db/entities/person_entity.dart';

class PersonModel {
  String id = '';
  String name = '';

  PersonModel({
    this.id = '',
    required this.name,
  });

  PersonModel.empty();

  PersonModel.fromJson(Map<String, dynamic> json){
    id = "${json['id'] ?? ''}";
    name = json['name'] ?? '';
  }

  Map<String, String> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }

  PersonModel.fromEntity(PersonEntity entity) {
    id = entity.id.toString();
    name =  entity.name;
  }

  PersonEntity toEntity() {
    return PersonEntity(null, name);
  }

  @override
  String toString() {
    return '$name ($id)';
  }
}
