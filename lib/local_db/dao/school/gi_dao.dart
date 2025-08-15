
import 'package:floor/floor.dart';

import '../../entities/school/asc_section_a_entity.dart';

@dao
abstract class GIDao {
  @Query('SELECT * FROM GIEntity')
  Future<List<GIEntity>> findAllGIList();

  @Query('SELECT * FROM GIEntity WHERE id = :id')
  Future<GIEntity?> findGIById(int id);

  @Query('SELECT * FROM GIEntity WHERE asc_id = :ascId')
  Future<GIEntity?> findGIByASCId(int ascId);

  @insert
  Future<int> insertGI(GIEntity gi);

  @update
  Future<void> updateGI(GIEntity gi);

  @delete
  Future<void> deleteGI(GIEntity gi);

  @Query('DELETE FROM GIEntity WHERE id = :id')
  Future<void> deleteGIById(int id);
}