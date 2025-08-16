import '../../../models/asc_form/asc_section_b_model.dart';
import '../../../models/asc_model.dart';
import '../../../utils/log.dart';
import '../../app_db_client.dart';
import '../../entities/school/asc_section_b_entity.dart';
import '../../rsu_database.dart';

/// Created By: Bilawal Mehmood Created on 15-Aug-2025
class AscSectionBFloorService {
  static final AscSectionBFloorService _instance = AscSectionBFloorService._private();

  AscSectionBFloorService._private();

  factory AscSectionBFloorService() {
    return _instance;
  }

  Future<int> saveOrUpdateAscSectionB({required AscSectionBModel ascSectionB}) async {

    final RSUDatabase database = await AppDBClient().initializeDB();
    if(ascSectionB.id!=null){
      Log.debug('SUpdating AscSectionB: ${ascSectionB.toJson()}', tag: "ASC_SECTION_B_SERVICE");
      await database.ascSectionBDao.updateAscSectionB(ascSectionB.toEntity());
      return ascSectionB.id!;
    }
    Log.debug('Saving AscSectionB: ${ascSectionB.toJson()}', tag: "ASC_SECTION_B_SERVICE");
    return await database.ascSectionBDao.insertAscSectionB(ascSectionB.toEntity());
  }

  Future<List<AscSectionBModel>> getAllAscSectionB() async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    List<AscSectionBEntity> entities = await database.ascSectionBDao.findAllAscSectionBList();
    return entities.map((e) => AscSectionBModel.fromEntity(e)).toList();
  }

  Future<AscSectionBModel?> getAscSectionBById({required int id}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    AscSectionBEntity? entity = await database.ascSectionBDao.findAscSectionBByASCId(id);
    return entity != null ? AscSectionBModel.fromEntity(entity) : null;
  }

  Future<AscSectionBModel?> getAscSectionBByASCId({required int ascId}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    AscSectionBEntity? entity = await database.ascSectionBDao.findAscSectionBByASCId(ascId);
    if(entity != null){
      AscSectionBModel ascSectionB =AscSectionBModel.fromEntity(entity);
      return ascSectionB;
    }
    return null;
  }
}