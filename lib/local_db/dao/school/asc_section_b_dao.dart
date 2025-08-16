import 'package:floor/floor.dart';
import 'package:rsu_mobile/local_db/entities/school/asc_section_b_entity.dart';

@dao
abstract class AscSectionBDao {
  @Query('SELECT * FROM asc_section_b_entity')
  Future<List<AscSectionBEntity>> findAllAscSectionBList();

  @Query('SELECT * FROM asc_section_b_entity WHERE id = :id')
  Future<AscSectionBEntity?> findAscSectionBById(int id);

  @Query('SELECT * FROM asc_section_b_entity WHERE asc_id = :ascId')
  Future<AscSectionBEntity?> findAscSectionBByASCId(int ascId);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<int> insertAscSectionB(AscSectionBEntity ascSectionB);

  @Update(onConflict: OnConflictStrategy.replace)
  Future<void> updateAscSectionB(AscSectionBEntity ascSectionB);

  @delete
  Future<void> deleteAscSectionB(AscSectionBEntity ascSectionB);

  @Query('DELETE FROM asc_section_b_entity WHERE id = :id')
  Future<void> deleteAscSectionBById(int id);
}