import 'package:floor/floor.dart';
import 'package:rsu_mobile/local_db/entities/school/asc_section_d_entity.dart';

@dao
abstract class AscSectionDDao {

  @Query('SELECT * FROM asc_section_d_entity WHERE asc_id = :ascId')
  Future<AscSectionDEntity?> findAscSectionDByASCId(int ascId);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<int> insertAscSectionD(AscSectionDEntity ascSectionD);

  @Update(onConflict: OnConflictStrategy.replace)
  Future<void> updateAscSectionD(AscSectionDEntity ascSectionD);

  @Query('DELETE FROM asc_section_d_entity WHERE asc_id = :ascId')
  Future<void> deleteAscSectionDByAscId(int ascId);
}
