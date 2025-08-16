
import 'package:floor/floor.dart';

import '../../entities/school/asc_section_a_entity.dart';

@dao
abstract class ASCSectionADao {
  @Query('SELECT * FROM asc_section_a_entity')
  Future<List<AscSectionAEntity>> findAllASCSectionAList();

  @Query('SELECT * FROM asc_section_a_entity WHERE id = :id')
  Future<AscSectionAEntity?> findASCSectionAById(int id);

  @Query('SELECT * FROM asc_section_a_entity WHERE asc_id = :ascId')
  Future<AscSectionAEntity?> findASCSectionAByASCId(int ascId);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<int> insertASCSectionA(AscSectionAEntity aSCSectionA);

  @Update(onConflict: OnConflictStrategy.replace)
  Future<void> updateASCSectionA(AscSectionAEntity aSCSectionA);

  @delete
  Future<void> deleteASCSectionA(AscSectionAEntity aSCSectionA);

  @Query('DELETE FROM asc_section_a_entity WHERE id = :id')
  Future<void> deleteASCSectionAById(int id);
}