import 'package:rsu_mobile/local_db/entities/school/asc_section_e_entity.dart';
import 'package:rsu_mobile/models/asc_form/asc_section_e_model.dart';

import '../../app_db_client.dart';
import '../../rsu_database.dart';

/// Created By: Amjad Ali Created on 17-Aug-2025
class AscSectionEFloorService {
  static final AscSectionEFloorService _instance = AscSectionEFloorService._private();

  AscSectionEFloorService._private();

  factory AscSectionEFloorService() {
    return _instance;
  }

  Future<int> saveOrUpdateAscSectionE({required AscSectionEModel ascSectionE}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();

    if (ascSectionE.id != null) {
      await database.ascSectionEDao.updateAscSectionE(ascSectionE.toEntity());
      return ascSectionE.id!;
    }

    return await database.ascSectionEDao.insertAscSectionE(ascSectionE.toEntity());
  }

  Future<AscSectionEModel> getAscSectionEByASCId({required int ascId}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    AscSectionEEntity? entity = await database.ascSectionEDao.findAscSectionEByASCId(ascId);
    AscSectionEModel ascSectionE = AscSectionEModel();
    if (entity != null) {
      ascSectionE = AscSectionEModel.fromEntity(entity);
    }
    return ascSectionE;
  }
}
