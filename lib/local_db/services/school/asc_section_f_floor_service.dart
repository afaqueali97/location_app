import '../../../models/asc_form/asc_section_b_model.dart';
import '../../../models/asc_form/asc_section_f_model.dart';
import '../../../models/asc_model.dart';
import '../../../utils/log.dart';
import '../../app_db_client.dart';
import '../../entities/school/asc_section_b_entity.dart';
import '../../entities/school/asc_section_f_entity.dart';
import '../../rsu_database.dart';

/// Created By: Bilawal Mehmood Created on 17-Aug-2025
class AscSectionFFloorService {
  static final AscSectionFFloorService _instance = AscSectionFFloorService._private();

  AscSectionFFloorService._private();

  factory AscSectionFFloorService() {
    return _instance;
  }

  Future<int> saveOrUpdateAscSectionF({required AscSectionFModel ascSectionF}) async {

    final RSUDatabase database = await AppDBClient().initializeDB();
    if(ascSectionF.id!=null){
      await database.ascSectionFDao.updateAscSectionF(ascSectionF.toEntity());
      return ascSectionF.id!;
    }
    return await database.ascSectionFDao.insertAscSectionF(ascSectionF.toEntity());
  }

  Future<AscSectionFModel?> getAscSectionFByASCId({required int ascId}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    AscSectionFEntity? entity = await database.ascSectionFDao.findAscSectionFByASCId(ascId);
    if(entity != null){
      AscSectionFModel ascSectionF =AscSectionFModel.fromEntity(entity);
      return ascSectionF;
    }
    return null;
  }
}