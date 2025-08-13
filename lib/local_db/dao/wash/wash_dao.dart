/// Created By: Amjad Jamali Created on 13-Aug-2025
import 'package:floor/floor.dart';
import 'package:rsu_mobile/local_db/entities/wash/wash_entity.dart';

@dao
abstract class WashDao {
  @Query('SELECT * FROM WashEntity')
  Future<List<WashEntity>> findAllWashList();

  @Query('SELECT * FROM WashEntity WHERE id = :id')
  Future<WashEntity?> findWashById(int id);

  @insert
  Future<int> insertWash(WashEntity survey);

  @update
  Future<void> updateWash(WashEntity survey);

  @delete
  Future<void> deleteWash(WashEntity survey);

  @Query('DELETE FROM WashEntity WHERE id = :id')
  Future<void> deleteWashById(int id);

  @Query('DELETE FROM WashEntity')
  Future<void> clearAllData();
}