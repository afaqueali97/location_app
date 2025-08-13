import 'package:rsu_mobile/local_db/app_db_client.dart';
import 'package:rsu_mobile/local_db/entities/wash/wash_senitation_entity.dart';
import 'package:rsu_mobile/local_db/paidar_database.dart';

import '../../../models/wash_survey_model.dart';

class WashSanitationFloorService {
  static final WashSanitationFloorService _instance =
      WashSanitationFloorService._private();

  WashSanitationFloorService._private();

  factory WashSanitationFloorService() {
    return _instance;
  }

  Future<int> saveOrUpdateWashSanitationWater(
      {required WashSanitationModel washSanitationModel}) async {
    // Save the image first if it exists and is new
    final PaidarDatabase database = await AppDBClient().initializeDB();
    if (washSanitationModel.id != null) {
      await database.washSanitationDao.updateWashSanitation(washSanitationModel.toEntity());
      return washSanitationModel.id!;
    }
    return await database.washSanitationDao.insertWashSanitation(washSanitationModel.toEntity());
  }

  Future<WashSanitationModel?> getWashSanitationByWashId({required int washId}) async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    WashSanitationEntity? entity = await database.washSanitationDao.findWashSanitationByWashId(washId);
    if (entity != null) {
      WashSanitationModel washSanitationModel = WashSanitationModel.fromEntity(entity);
      return washSanitationModel;
    }
    return null;
  }
}
