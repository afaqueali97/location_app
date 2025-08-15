import 'package:floor/floor.dart';

import '../../entities/school/asc_section_h_entity.dart';

@dao
abstract class SectionHDao {
  @Query('SELECT * FROM SectionHEntity')
  Future<List<SectionHEntity>> findAllSectionHList();

  @Query('SELECT * FROM SectionHEntity WHERE id = :id')
  Future<SectionHEntity?> findSectionHById(int id);

  @Query('SELECT * FROM SectionHEntity WHERE asc_id = :ascId')
  Future<SectionHEntity?> findSectionHByASCId(int ascId);

  @insert
  Future<int> insertSectionH(SectionHEntity sectionH);

  @update
  Future<void> updateSectionH(SectionHEntity sectionH);

  @delete
  Future<void> deleteSectionH(SectionHEntity sectionH);

  @Query('DELETE FROM SectionHEntity WHERE id = :id')
  Future<void> deleteSectionHById(int id);

  @Query('DELETE FROM SectionHEntity')
  Future<void> clearAllData();
}
