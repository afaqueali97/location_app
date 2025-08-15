
import '../../../models/asc_form/asc_section_h_model.dart';
import '../../app_db_client.dart';
import '../../entities/school/asc_section_h_entity.dart';
import '../../rsu_database.dart';


class SectionHFloorService {
  static final SectionHFloorService _instance = SectionHFloorService._private();

  SectionHFloorService._private();

  factory SectionHFloorService() {
    return _instance;
  }

  Future<int> saveOrUpdateSectionH({required SectionHModel sectionH}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    if (sectionH.id != null) {
      await database.sectionHDao.updateSectionH(sectionH.toEntity());
      return sectionH.id!;
    }
    return await database.sectionHDao.insertSectionH(sectionH.toEntity());
  }

  Future<List<SectionHModel>> getAllSectionH() async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    List<SectionHEntity> entities = await database.sectionHDao.findAllSectionHList();
    return entities.map((e) => SectionHModel.fromEntity(e)).toList();
  }

  Future<SectionHModel?> getSectionHById({required int id}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    SectionHEntity? entity = await database.sectionHDao.findSectionHById(id);
    return entity != null ? SectionHModel.fromEntity(entity) : null;
  }

  Future<SectionHModel?> getSectionHByASCId({required int ascId}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    SectionHEntity? entity = await database.sectionHDao.findSectionHByASCId(ascId);
    if (entity != null) {
      return SectionHModel.fromEntity(entity);
    }
    return null;
  }

  Future<void> deleteSectionH({required int id}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    await database.sectionHDao.deleteSectionHById(id);
  }
}
