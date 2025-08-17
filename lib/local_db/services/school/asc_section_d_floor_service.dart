import '../../../models/asc_form/asc_section_d_model.dart';
import '../../app_db_client.dart';
import '../../entities/school/asc_section_d_entity.dart';
import '../../rsu_database.dart';

/// Created By: Amjad Ali Created on 17-Aug-2025
class AscSectionDFloorService {
  static final AscSectionDFloorService _instance = AscSectionDFloorService._private();

  AscSectionDFloorService._private();

  factory AscSectionDFloorService() {
    return _instance;
  }

  Future<int> saveOrUpdateAscSectionD({required AscSectionDModel ascSectionD}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();

    if (ascSectionD.id != null) {
      await database.ascSectionDDao.updateAscSectionD(ascSectionD.toEntity());
      return ascSectionD.id!;
    }

    return await database.ascSectionDDao.insertAscSectionD(ascSectionD.toEntity());
  }

  Future<AscSectionDModel> getAscSectionDByASCId({required int ascId}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    AscSectionDEntity? entity = await database.ascSectionDDao.findAscSectionDByASCId(ascId);
    AscSectionDModel ascSectionD = AscSectionDModel();
    if (entity != null) {
      ascSectionD = AscSectionDModel.fromEntity(entity);
    }
    ascSectionD.totalSindhi.readOnly = true;
    ascSectionD.totalUrdu.readOnly = true;
    ascSectionD.totalEnglish.readOnly = true;
    return ascSectionD;
  }
}
