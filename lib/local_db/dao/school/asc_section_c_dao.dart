import 'package:floor/floor.dart';

import '../../entities/school/asc_section_c_entity.dart';

@dao
abstract class AscSectionCDao {
  @Query('SELECT * FROM SectionCEntity')
  Future<List<AscSectionCEntity>> findAllSectionCEntitiesList();

  @Query('SELECT * FROM SectionCEntity WHERE id = :id')
  Future<AscSectionCEntity?> findSectionCEntityById(int id);

  @Query('SELECT * FROM SectionCEntity WHERE asc_id = :ascId')
  Future<AscSectionCEntity?> findSectionCEntityByASCId(int ascId);

  @insert
  Future<int> insertCF(AscSectionCEntity cf);

  @update
  Future<void> updateCF(AscSectionCEntity cf);

  @delete
  Future<void> deleteCF(AscSectionCEntity cf);

  @Query('DELETE FROM SectionCEntity WHERE id = :id')
  Future<void> deleteCFById(int id);
}