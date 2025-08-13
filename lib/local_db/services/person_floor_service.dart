
import 'package:rsu_mobile/local_db/entities/person_entity.dart';
import 'package:rsu_mobile/local_db/paidar_database.dart';
import 'package:rsu_mobile/models/person_model.dart';

import '../app_db_client.dart';

class PersonFloorService {

  static final PersonFloorService _instance =  PersonFloorService._private();

  PersonFloorService._private();

  factory PersonFloorService() {
    return _instance;
  }

  Future<void> savePerson({required PersonModel person}) async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    await database.personDao.insertPerson(person.toEntity());
  }

  Future<List<PersonModel>> getAllPersons() async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    List<PersonEntity> persons = await database.personDao.findAllPerson();


    List<PersonModel> models = [];
    for(PersonEntity e in persons){
      models.add(PersonModel.fromEntity(e));
    }


    return persons.map((e)=> PersonModel.fromEntity(e)).toList();

    return models;



    // return persons.map((e) => PersonModel.fromEntity(e)).toList();




  }

  Future<PersonModel> getPersonById({required int personId}) async{
    final PaidarDatabase database = await AppDBClient().initializeDB();
    PersonModel person= PersonModel.empty();
    PersonEntity? personEntity=await database.personDao.findPersonById(personId);
    if(personEntity != null){
      return PersonModel.fromEntity(personEntity);
    }
    return person;
  }

}
