import 'package:rsu_mobile/local_db/entities/school/gi_entity.dart';
import 'package:rsu_mobile/models/asc_model.dart';

import '../../app_db_client.dart';
import '../../rsu_database.dart';

/// Created By: Bilawal Mehmood Created on 14-Aug-2025
class GIFloorService {
  static final GIFloorService _instance = GIFloorService._private();

  GIFloorService._private();

  factory GIFloorService() {
    return _instance;
  }

  Future<int> saveOrUpdateGI({required GIModel gi}) async {

    final RSUDatabase database = await AppDBClient().initializeDB();
    if(gi.id!=null){
      await database.giDao.updateGI(gi.toEntity());
      return gi.id!;
    }
    return await database.giDao.insertGI(gi.toEntity());
  }

  Future<List<GIModel>> getAllGI() async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    List<GIEntity> entities = await database.giDao.findAllGIList();
    return entities.map((e) => GIModel.fromEntity(e)).toList();
  }

  Future<GIModel?> getGIById({required int id}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    GIEntity? entity = await database.giDao.findGIByASCId(id);
    return entity != null ? GIModel.fromEntity(entity) : null;
  }

  Future<GIModel?> getGIByASCId({required int ascId}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    GIEntity? entity = await database.giDao.findGIByASCId(ascId);
    if(entity != null){
      GIModel giModel =GIModel.fromEntity(entity);
      return giModel;
    }
    return null;
  }

}