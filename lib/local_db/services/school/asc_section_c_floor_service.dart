import '../../../models/asc_form/asc_section_c_model.dart';
import '../../app_db_client.dart';
import '../../entities/school/asc_section_c_entity.dart';
import '../../rsu_database.dart';

class AscSectionCFloorService {
  static final AscSectionCFloorService _instance = AscSectionCFloorService._private();

  AscSectionCFloorService._private();

  factory AscSectionCFloorService() {
    return _instance;
  }

  Future<int> saveOrUpdateSectionCModel({required AscSectionCModel ascSectionCModel}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    if (ascSectionCModel.id != null) {
      await database.ascSectionCDao.updateCF(ascSectionCModel.toEntity());
      return ascSectionCModel.id!;
    }
    return await database.ascSectionCDao.insertCF(ascSectionCModel.toEntity());
  }

  Future<List<AscSectionCModel>> getAllSectionCModel() async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    List<AscSectionCEntity> entities = await database.ascSectionCDao.findAllSectionCEntitiesList();
    return entities.map((e) => AscSectionCModel.fromEntity(e)).toList();
  }

  Future<AscSectionCModel?> getSectionCModelById({required int id}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    AscSectionCEntity? entity = await database.ascSectionCDao.findSectionCEntityById(id);
    return entity != null ? AscSectionCModel.fromEntity(entity) : null;
  }

  Future<AscSectionCModel?> getSectionCModelByASCId({required int ascId}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    AscSectionCEntity? entity = await database.ascSectionCDao.findSectionCEntityByASCId(ascId);
    if (entity != null) {
      AscSectionCModel sectionCModel = AscSectionCModel.fromEntity(entity);
      return sectionCModel;
    }
    return null;
  }
}