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
      for(var image in ascSectionI.ascImage){
        image.ascId= ascSectionI.id;
        await ImagesFloorService().updateImage(image);
    }
      await database.ascSectionIDao.updateAscSectionI(ascSectionI.toEntity());
      return ascSectionI.id!;
    }
    int id = await database.ascSectionIDao.insertAscSectionI(ascSectionI.toEntity());
    if(id > 0) {
      for(var image in ascSectionI.ascImage){
        image.id = DateTime.now().millisecondsSinceEpoch.toString(); // Generate a unique ID for the image
        image.ascId= id; // Ensure unique ID for the image
        await ImagesFloorService().saveImage(image);
      }
    }
    return id;
  }



  Future<AscSectionIModel?> getAscSectionIByASCId({required int ascId}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    AscSectionIEntity? entity = await database.ascSectionIDao.findAscSectionIByASCId(ascId);
    if(entity != null){
      AscSectionIModel ascSectionI =AscSectionIModel.fromEntity(entity);
      ascSectionI.ascImage = await ImagesFloorService().getImagesList(ascId: ascSectionI.id!.toString());
      return ascSectionI;
    }
    return null;
  }
}