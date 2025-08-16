
import '../../../models/asc_form/asc_section_g_model.dart';
import '../../app_db_client.dart';

import '../../entities/school/asc_section_g_entity.dart';
import '../../rsu_database.dart';


class AscSectionGFloorService {
  static final AscSectionGFloorService _instance = AscSectionGFloorService._private();

  AscSectionGFloorService._private();

  factory AscSectionGFloorService() {
    return _instance;
  }

  Future<int> saveOrUpdateAscSectionG({required AscSectionGModel sectionG}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    if (sectionG.id != null) {
      await database.ascSectionGDao.updateAscSectionG(sectionG.toEntity());
      return sectionG.id!;
    }
    return await database.ascSectionGDao.insertAscSectionG(sectionG.toEntity());
  }

  Future<List<AscSectionGModel>> getAllAscSectionG() async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    List<AscSectionGEntity> entities = await database.ascSectionGDao.findAllAscSectionGList();
    return entities.map((e) => AscSectionGModel.fromEntity(e)).toList();
  }

  Future<AscSectionGModel?> getAscSectionGById({required int id}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    AscSectionGEntity? entity = await database.ascSectionGDao.findAscSectionGById(id);
    return entity != null ? AscSectionGModel.fromEntity(entity) : null;
  }

  Future<AscSectionGModel?> getAscSectionGByASCId({required int ascId}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    AscSectionGEntity? entity = await database.ascSectionGDao.findAscSectionGByASCId(ascId);
    if (entity != null) {
      return AscSectionGModel.fromEntity(entity);
    }
    return null;
  }

  Future<void> deleteAscSectionG({required int id}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    await database.ascSectionGDao.deleteAscSectionGById(id);
  }
}
