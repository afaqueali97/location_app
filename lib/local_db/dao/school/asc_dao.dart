import 'package:floor/floor.dart';

import '../../entities/school/asc_entity.dart';

@dao
abstract class ASCDao {
  @Query('SELECT * FROM ASCEntity')
  Future<List<ASCEntity>> findAllASCList();

  @Query('SELECT * FROM ASCEntity WHERE id = :id')
  Future<ASCEntity?> findASCById(int id);

  @insert
  Future<int> insertASC(ASCEntity survey);

  @update
  Future<void> updateASC(ASCEntity survey);

  @delete
  Future<void> deleteASC(ASCEntity survey);

  @Query('DELETE FROM ASCEntity WHERE id = :id')
  Future<void> deleteASCById(int id);

  @Query('DELETE FROM ASCEntity')
  Future<void> clearAllData();
}