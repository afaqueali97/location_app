import 'package:floor/floor.dart';

import '../../entities/metadata/metadata_entity.dart';

@dao
abstract class MetadataDao {
  @Query('SELECT * FROM MetadataEntity WHERE type = :type')
  Future<List<MetadataEntity>> getAllMetadata(String type);

  @Query('SELECT * FROM MetadataEntity WHERE type = :type AND id = :id')
  Future<MetadataEntity?> getMetadataById(String type, String id);

  @Query('SELECT * FROM MetadataEntity WHERE type = :type AND parentId = :parentId')
  Future<List<MetadataEntity>> getAllMetadataByParentId(String type, String parentId);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<int?> insertMetadata(MetadataEntity metadata);

  @delete
  Future<int?> deleteMetadata(MetadataEntity metadata);

  @Query('DELETE FROM MetadataEntity WHERE type = :type')
  Future<int?> deleteAllMetadata(String type);
}
