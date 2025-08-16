import 'package:floor/floor.dart';

import 'asc_entity.dart';

@Entity(
    tableName: 'ImageEntity',
    foreignKeys: [
      ForeignKey(
        childColumns: ['asc_id'],
        parentColumns: ['id'],
        entity: ASCEntity,
        onDelete: ForeignKeyAction.cascade,
      )
    ],
    indices: [Index(value: ['asc_id'])]
)
class ImageEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  @ColumnInfo(name: 'asc_id')
  int? surveyId;

  final String imageId;
  final String path;

  final String imageData;
  final String createdBy;
  final String name;
  final String mediaType;
  final String createdAt;
  // final bool isSyned;

  ImageEntity({
    this.id,
    this.surveyId,
    required this.imageId,
    required this.path,
    required this.imageData,
    required this.createdBy,
    required this.name,
    required this.mediaType,
    required this.createdAt,
  });
}