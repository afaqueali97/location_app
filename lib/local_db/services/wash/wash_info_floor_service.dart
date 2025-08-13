import 'package:rsu_mobile/local_db/entities/wash/wash_info_entity.dart';
import 'package:rsu_mobile/models/wash_survey_model.dart';
import '../../app_db_client.dart';
import '../../paidar_database.dart';

class WashInfoFloorService {
  static final WashInfoFloorService _instance = WashInfoFloorService._private();

  WashInfoFloorService._private();

  /// Created By: Amjad Jamali Created on 13-Aug-2025
  factory WashInfoFloorService() {
    return _instance;
  }

  Future<int> saveOrUpdateWashInfo({required WashInfoModel washInfo}) async {
    // Save the image first if it exists and is new
    final PaidarDatabase database = await AppDBClient().initializeDB();
    if(washInfo.id!=null){
      await database.washInfoDao.updateWashInfo(washInfo.toEntity());
      return washInfo.id!;
    }
    return await database.washInfoDao.insertWashInfo(washInfo.toEntity());
  }

  Future<List<WashInfoModel>> getAllWashInfo() async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    List<WashInfoEntity> entities = await database.washInfoDao.findAllWashInfoList();
    return entities.map((e) => WashInfoModel.fromEntity(e)).toList();
  }

  Future<WashInfoModel?> getSurveyHHById({required int id}) async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    WashInfoEntity? entity = await database.washInfoDao.findWashInfoById(id);
    return entity != null ? WashInfoModel.fromEntity(entity) : null;
  }

  Future<WashInfoModel?> getSurveyHHByWashId({required int washId}) async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    WashInfoEntity? entity = await database.washInfoDao.findWashInfoByWashId(washId);
    if(entity != null){
      WashInfoModel hhModel =WashInfoModel.fromEntity(entity);
      return hhModel;
    }
    return null;
  }

}