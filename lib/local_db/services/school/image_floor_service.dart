import 'package:rsu_mobile/local_db/rsu_database.dart';

import '../../../models/image_model.dart';
import '../../app_db_client.dart';
import '../../entities/school/image_entity.dart';

class ImagesFloorService {

  static final ImagesFloorService _instance =  ImagesFloorService._private();

  ImagesFloorService._private();

  factory ImagesFloorService() {
    return _instance;
  }

  Future<int> saveImage(ImageModel imageModel) async {
    try {
      final RSUDatabase database = await AppDBClient().initializeDB();
      return await database.imageDao.insertImage(imageModel.toEntity());
    } on Exception catch (_) {
      return -1;
    }
  }
  Future<int> deleteImageById(String id) async {
    try {
      final RSUDatabase database = await AppDBClient().initializeDB();
      return await database.imageDao.deleteImageById(id) ?? -1;
    } on Exception catch (e) {
      //todo remove this
      // Log.debug(e.toString(),tag: "Delete Image By Id");
      return -1;
    }
  }

  Future<List<ImageModel>> getImagesList({required String ascId}) async {
    List<ImageModel> images = [];
    final RSUDatabase database = await AppDBClient().initializeDB();
    List<ImageEntity> imageEntities = await database.imageDao.getAllImages();
    for (ImageEntity imageEntity in imageEntities) {
      if (imageEntity.ascId.toString() == ascId) {
        images.add(ImageModel.fromEntity(imageEntity));
      }
    }
    return images;
  }

  Future<ImageModel?> getImageById(String imageId) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    ImageEntity? imageEntity = await database.imageDao.getImageByImageId(imageId);
    if(imageEntity != null) {
      return ImageModel.fromEntity(imageEntity);
    }
    return null;
  }

  Future<int> updateImage(ImageModel image) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    return await database.imageDao.updateImage(image.toEntity());
  }

  Future<int> deleteImage(ImageEntity image) async {
    try {
      final RSUDatabase database = await AppDBClient().initializeDB();
      return await database.imageDao.deleteImage(image);
    } on Exception catch (e) {
      //todo remove this
      // Log.debug(e.toString(),tag: "Delete Image");
      return -1;
    }
  }
}