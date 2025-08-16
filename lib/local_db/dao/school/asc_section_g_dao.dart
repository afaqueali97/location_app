import 'package:floor/floor.dart';

import '../../entities/school/asc_section_g_entity.dart';



@dao
abstract class AscSectionGDao {
  @Query('SELECT * FROM AscSectionGEntity')
  Future<List<AscSectionGEntity>> findAllAscSectionGList();

  @Query('SELECT * FROM AscSectionGEntity WHERE id = :id')
  Future<AscSectionGEntity?> findAscSectionGById(int id);

  @Query('SELECT * FROM AscSectionGEntity WHERE asc_id = :ascId')
  Future<AscSectionGEntity?> findAscSectionGByASCId(int ascId);

  @insert
  Future<int> insertAscSectionG(AscSectionGEntity sectionG);

  @update
  Future<void> updateAscSectionG(AscSectionGEntity sectionG);

  @delete
  Future<void> deleteAscSectionG(AscSectionGEntity sectionG);

  @Query('DELETE FROM AscSectionGEntity WHERE id = :id')
  Future<void> deleteAscSectionGById(int id);

  @Query('DELETE FROM AscSectionGEntity')
  Future<void> clearAllData();
}
