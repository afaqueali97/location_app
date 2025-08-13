/// Created By: Amjad Jamali Created on 13-Aug-2025
import 'package:rsu_mobile/local_db/app_db_client.dart';
import 'package:rsu_mobile/local_db/paidar_database.dart';

import '../../../models/wash_survey_model.dart';
import '../../entities/wash/wash_water_entity.dart';

class WashWaterFloorService {
  static final WashWaterFloorService _instance =
      WashWaterFloorService._private();

  WashWaterFloorService._private();

  factory WashWaterFloorService() {
    return _instance;
  }

  Future<int> saveOrUpdateWashWater({required WashWaterModel washWater}) async {
    // Save the image first if it exists and is new
    final PaidarDatabase database = await AppDBClient().initializeDB();
    if (washWater.id != null) {
      await database.washWaterDao.updateWashWater(washWater.toEntity());
      return washWater.id!;
    }
    return await database.washWaterDao.insertWashWater(washWater.toEntity());
  }

  Future<WashWaterModel?> getWashWaterByWashId({required int washId}) async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    WashWaterEntity? entity =
        await database.washWaterDao.findWashWaterByWashId(washId);
    if (entity != null) {
      WashWaterModel washWaterModel = WashWaterModel.fromEntity(entity);
      return washWaterModel;
    }
    return null;
  }
}
