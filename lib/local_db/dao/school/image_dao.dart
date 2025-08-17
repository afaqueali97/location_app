import 'package:floor/floor.dart';

import '../../entities/school/image_entity.dart';


@dao
abstract class ImageDao {
  @Query('SELECT * FROM ImageEntity')
  Future<List<ImageEntity>> getAllImages();

  @Query('SELECT * FROM ImageEntity WHERE path = :path LIMIT 1')
  Future<ImageEntity?> getImageByPath(String path);

  @Query('SELECT * FROM ImageEntity WHERE imageId = :imageId LIMIT 1')
  Future<ImageEntity?> getImageByImageId(String imageId);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<int> insertImage(ImageEntity image);

  @Update(onConflict: OnConflictStrategy.replace)
  Future<int> updateImage(ImageEntity image);

  @delete
  Future<int> deleteImage(ImageEntity image);

  @Query('DELETE FROM ImageEntity WHERE imageId = :imageId')
  Future<int?> deleteImageById(String imageId);

  @Query('DELETE FROM ImageEntity WHERE asc_id = :surveyId')
  Future<int?> deleteImageByASCId(int surveyId);
}
