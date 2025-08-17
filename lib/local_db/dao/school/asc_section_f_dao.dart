import 'package:floor/floor.dart';
import '../../entities/school/asc_section_f_entity.dart';

@dao
abstract class AscSectionFDao {
  @Query('SELECT * FROM asc_section_f_entity')
  Future<List<AscSectionFEntity>> findAllAscSectionFList();

  @Query('SELECT * FROM asc_section_f_entity WHERE id = :id')
  Future<AscSectionFEntity?> findAscSectionFById(int id);

  @Query('SELECT * FROM asc_section_f_entity WHERE asc_id = :ascId')
  Future<AscSectionFEntity?> findAscSectionFByASCId(int ascId);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<int> insertAscSectionF(AscSectionFEntity ascSectionF);

  @Update(onConflict: OnConflictStrategy.replace)
  Future<void> updateAscSectionF(AscSectionFEntity ascSectionF);

  @delete
  Future<void> deleteAscSectionF(AscSectionFEntity ascSectionF);

  @Query('DELETE FROM asc_section_f_entity WHERE id = :id')
  Future<void> deleteAscSectionFById(int id);
}