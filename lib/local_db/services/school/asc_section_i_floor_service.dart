import '../../../models/asc_form/asc_section_i_model.dart';
import '../../../utils/log.dart';
import '../../app_db_client.dart';
import '../../entities/school/asc_section_i_entity.dart';
import '../../rsu_database.dart';
import 'image_floor_service.dart';

/// Created By: Bilawal Mehmood Created on 15-Aug-2025
class AscSectionIFloorService {
  static final AscSectionIFloorService _instance = AscSectionIFloorService._private();

  AscSectionIFloorService._private();

  factory AscSectionIFloorService() {
    return _instance;
  }

  Future<int> saveOrUpdateAscSectionI({required AscSectionIModel ascSectionI}) async {

    final RSUDatabase database = await AppDBClient().initializeDB();
    if(ascSectionI.id!=null){
      Log.debug('SUpdating AscSectionI: ${ascSectionI.toJson()}', tag: "ASC_SECTION_B_SERVICE");
      for(var image in ascSectionI.ascImage){
        image.ascId= ascSectionI.id;
        await ImagesFloorService().updateImage(image);
        Log.debug('Saving Image: ${image.toJson()}', tag: "ASC_SECTION_B_SERVICE");
      }
      await database.ascSectionIDao.updateAscSectionI(ascSectionI.toEntity());
      return ascSectionI.id!;
    }
    Log.debug('Saving AscSectionI: ${ascSectionI.toJson()}', tag: "ASC_SECTION_B_SERVICE");
    int id = await database.ascSectionIDao.insertAscSectionI(ascSectionI.toEntity());
    if(id > 0) {
      ascSectionI.id = id;
      for(var image in ascSectionI.ascImage){
        image.ascId= id;
        await ImagesFloorService().updateImage(image);
      }
    }
    return id;
  }

  Future<List<AscSectionIModel>> getAllAscSectionI() async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    List<AscSectionIEntity> entities = await database.ascSectionIDao.findAllAscSectionIList();
    return entities.map((e) => AscSectionIModel.fromEntity(e)).toList();
  }

  Future<AscSectionIModel?> getAscSectionIById({required int id}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    AscSectionIEntity? entity = await database.ascSectionIDao.findAscSectionIByASCId(id);
    return entity != null ? AscSectionIModel.fromEntity(entity) : null;
  }

  Future<AscSectionIModel?> getAscSectionIByASCId({required int ascId}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    AscSectionIEntity? entity = await database.ascSectionIDao.findAscSectionIByASCId(ascId);
    if(entity != null){
      AscSectionIModel ascSectionI =AscSectionIModel.fromEntity(entity);
      return ascSectionI;
    }
    return null;
  }
}