import 'package:rsu_mobile/local_db/entities/wash/wash_entity.dart';
import 'package:rsu_mobile/local_db/services/wash/wash_info_floor_service.dart';
import 'package:rsu_mobile/local_db/services/wash/wash_senitation_floor_service.dart';
import 'package:rsu_mobile/local_db/services/wash/wash_water_floor_service.dart';

import '../../../models/wash_survey_model.dart';
import '../../../utils/log.dart';
import '../../app_db_client.dart';
import '../../paidar_database.dart';


class WashFloorService {
  static final WashFloorService _instance = WashFloorService._private();

  WashFloorService._private();

  factory WashFloorService() {
    return _instance;
  }

  Future<dynamic> fetchAllWashList() async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    try {
      final washEntities = await database.washDao.findAllWashList();
      final loadedWashList = <WashSurveyModel>[];

      for (final washEntity in washEntities) {
        final washObject = WashSurveyModel.fromEntity(washEntity);

        // Load Household Information (HH)
        final washInfoEntity = await WashInfoFloorService().getSurveyHHByWashId(
          washId: washEntity.id!,
        );
        if (washInfoEntity != null) {
          washObject.info = washInfoEntity;
        }
        // Load Water
        final washWaterEntity = await WashWaterFloorService().getWashWaterByWashId(washId: washEntity.id!);
        if (washWaterEntity != null) {
          washObject.water = washWaterEntity;
        }

        // Load Sanitation
        final washSanitationEntity = await WashSanitationFloorService().getWashSanitationByWashId(washId: washEntity.id!);
        if (washSanitationEntity != null) {
          washObject.sanitation = washSanitationEntity;
        }

        loadedWashList.add(washObject);
      }

      return loadedWashList;
    } catch (e, stackTrace) {
      return 'Error loading surveys: ${e.toString()}';
    }
  }

  Future<String> clearDatabase() async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    try {
      await database.washDao.clearAllData();
      return 'Database cleared successfully!';
    } catch (e) {
      return 'Error clearing database: ${e.toString()}';
    }
  }

  Future<int> saveWash({required WashSurveyModel wash}) async {
    final PaidarDatabase database = await AppDBClient().initializeDB();

    // First save all related entities
    final infoId =
        await database.washInfoDao.insertWashInfo(wash.info.toEntity());
    /*  int? waterId ;
    int? sanitationId ;
*/

    // Now create the wash entity with all the foreign keys
    final washEntity = WashEntity(
      null, // auto-generated id
      wash.currentSectionId,
      /* waterId,
      sanitationId,*/
    );

    return await database.washDao.insertWash(washEntity);
  }

  Future<WashSurveyModel> getWashById({required int washId}) async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    final washEntity = await database.washDao.findWashById(washId);

    if (washEntity == null) {
      return WashSurveyModel();
    }

    // Load all related entities
    final info = await WashInfoFloorService().getSurveyHHByWashId(
      washId: washEntity.id!,
    );
    final sanitation =
        await WashSanitationFloorService().getWashSanitationByWashId(
      washId: washEntity.id!,
    );

    final water = await WashWaterFloorService().getWashWaterByWashId(
      washId: washEntity.id!,
    );

    // Create and return the survey model
    WashSurveyModel model = WashSurveyModel()
      ..id = washId
      ..currentSectionId = washEntity.currentSectionId
      ..info = info ?? WashInfoModel()
      ..water = water ?? WashWaterModel()
      ..sanitation = sanitation ?? WashSanitationModel();

    // Log.debug("-----------------------------${model.toString()}", tag: "Getting this survey model in survey floor service");

    return model;
  }

  Future<List<WashSurveyModel>> getAllWashList() async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    final washList = await database.washDao.findAllWashList();

    final List<WashSurveyModel> washModels = [];

    for (var wash in washList) {
      washModels.add(await getWashById(washId: wash.id!));
    }

    return washModels;
  }

  Future<int> createEmptyWashAndReturnId() async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    final washEntity = WashEntity(null, 0);
    return await database.washDao.insertWash(washEntity);
  }

  Future<void> updateWashInDatabase(WashSurveyModel washModel) async {
    if (washModel.id == null) return;

    try {
      final database = await AppDBClient().initializeDB();

      // Create updated survey entity with all current IDs
      final washEntity = WashEntity(
        washModel.id,
        washModel.currentSectionId,
        /* washModel.water.id,
        washModel.sanitation.id,*/
      );

      await database.washDao.updateWash(washEntity);
    } catch (e) {
      Log.debug('---------------Failed to update survey: $e',tag: "inside survey floor service update record process");
      rethrow;
    }
  }

  Future<void> deleteWashById(int washId) async {
    final PaidarDatabase database = await AppDBClient().initializeDB();

    await database.washDao.deleteWashById(washId);
  }
}
