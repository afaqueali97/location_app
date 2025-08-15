import 'package:rsu_mobile/local_db/entities/school/asc_section_a_entity.dart';
import 'package:rsu_mobile/models/asc_model.dart';

import '../../../models/asc_form/asc_section_a_model.dart';
import '../../app_db_client.dart';
import '../../rsu_database.dart';

/// Created By: Bilawal Mehmood Created on 14-Aug-2025
class GIFloorService {
  static final GIFloorService _instance = GIFloorService._private();

  GIFloorService._private();

  factory GIFloorService() {
    return _instance;
  }

  Future<int> saveOrUpdateGI({required AscSectionAModel gi}) async {

    final RSUDatabase database = await AppDBClient().initializeDB();
    if(gi.id!=null){
      await database.giDao.updateGI(gi.toEntity());
      return gi.id!;
    }
    return await database.giDao.insertGI(gi.toEntity());
  }

  Future<List<AscSectionAModel>> getAllGI() async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    List<GIEntity> entities = await database.giDao.findAllGIList();
    return entities.map((e) => AscSectionAModel.fromEntity(e)).toList();
  }

  Future<AscSectionAModel?> getGIById({required int id}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    GIEntity? entity = await database.giDao.findGIByASCId(id);
    return entity != null ? AscSectionAModel.fromEntity(entity) : null;
  }

  Future<AscSectionAModel?> getGIByASCId({required int ascId}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    GIEntity? entity = await database.giDao.findGIByASCId(ascId);
    if(entity != null){
      AscSectionAModel giModel =AscSectionAModel.fromEntity(entity);
      return giModel;
    }
    return null;
  }

}