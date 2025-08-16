import 'package:floor/floor.dart';
import 'package:rsu_mobile/local_db/entities/school/asc_section_b_entity.dart';

import '../../entities/school/asc_section_i_entity.dart';

@dao
abstract class AscSectionIDao {
  @Query('SELECT * FROM asc_section_i_entity')
  Future<List<AscSectionIEntity>> findAllAscSectionIList();

  @Query('SELECT * FROM asc_section_i_entity WHERE id = :id')
  Future<AscSectionIEntity?> findAscSectionIById(int id);

  @Query('SELECT * FROM asc_section_i_entity WHERE asc_id = :ascId')
  Future<AscSectionIEntity?> findAscSectionIByASCId(int ascId);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<int> insertAscSectionI(AscSectionIEntity ascSectionI);

  @Update(onConflict: OnConflictStrategy.replace)
  Future<void> updateAscSectionI(AscSectionIEntity ascSectionI);

  @delete
  Future<void> deleteAscSectionI(AscSectionIEntity ascSectionI);

  @Query('DELETE FROM asc_section_i_entity WHERE id = :id')
  Future<void> deleteAscSectionIById(int id);
}