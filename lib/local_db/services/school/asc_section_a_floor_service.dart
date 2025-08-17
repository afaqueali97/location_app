import 'package:rsu_mobile/local_db/entities/school/asc_section_a_entity.dart';
import 'package:rsu_mobile/models/asc_model.dart';

import '../../../models/asc_form/asc_section_a_model.dart';
import '../../../utils/log.dart';
import '../../app_db_client.dart';
import '../../rsu_database.dart';

/// Created By: Bilawal Mehmood Created on 14-Aug-2025
class AscSectionAFloorService {
  static final AscSectionAFloorService _instance = AscSectionAFloorService._private();

  AscSectionAFloorService._private();

  factory AscSectionAFloorService() {
    return _instance;
  }

  Future<int> saveOrUpdateASCSectionA({required AscSectionAModel gi}) async {

    final RSUDatabase database = await AppDBClient().initializeDB();
    if(gi.id!=null){
      await database.ascSectionADao.updateASCSectionA(gi.toEntity());
      return gi.id!;
    }
    return await database.ascSectionADao.insertASCSectionA(gi.toEntity());
  }

  Future<List<AscSectionAModel>> getAllASCSectionA() async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    List<AscSectionAEntity> entities = await database.ascSectionADao.findAllASCSectionAList();
    return entities.map((e) => AscSectionAModel.fromEntity(e)).toList();
  }

  Future<AscSectionAModel?> getASCSectionAById({required int id}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    AscSectionAEntity? entity = await database.ascSectionADao.findASCSectionAById(id);
    return entity != null ? AscSectionAModel.fromEntity(entity) : null;
  }

  Future<AscSectionAModel?> getASCSectionAByASCId({required int ascId}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    AscSectionAEntity? entity = await database.ascSectionADao.findASCSectionAByASCId(ascId);
    if(entity != null){
      AscSectionAModel ascSectionA =AscSectionAModel.fromEntity(entity);
      return ascSectionA;
    }
    return null;
  }

}