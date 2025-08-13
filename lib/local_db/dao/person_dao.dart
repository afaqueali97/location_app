/// Created By: Amjad Jamali Created on 13-Aug-2025

import 'package:floor/floor.dart';
import 'package:rsu_mobile/local_db/entities/person_entity.dart';

@dao
abstract class PersonDao {
  @Query('SELECT * FROM PersonEntity')
  Future<List<PersonEntity>> findAllPerson();

  @Query('SELECT * FROM PersonEntity WHERE id = :id')
  Future<PersonEntity?> findPersonById(int id);

  @insert
  Future<void> insertPerson(PersonEntity person);
}