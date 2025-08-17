import 'package:floor/floor.dart';
import 'package:rsu_mobile/local_db/entities/school/asc_section_e_entity.dart';

@dao
abstract class AscSectionEDao {

  @Query('SELECT * FROM asc_section_e_entity WHERE asc_id = :ascId')
  Future<AscSectionEEntity?> findAscSectionEByASCId(int ascId);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<int> insertAscSectionE(AscSectionEEntity ascSectionD);

  @Update(onConflict: OnConflictStrategy.replace)
  Future<void> updateAscSectionE(AscSectionEEntity ascSectionD);

  @Query('DELETE FROM asc_section_e_entity WHERE asc_id = :ascId')
  Future<void> deleteAscSectionEByAscId(int ascId);

}
