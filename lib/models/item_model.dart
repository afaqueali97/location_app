
import 'package:rsu_mobile/local_db/entities/metadata/metadata_entity.dart';

class ItemModel {
  final String id;
  final String title;
  final String subtitle;

  /// Created By: Amjad Jamali Created on 13-Aug-2025
  ItemModel(this.id, this.title,{this.subtitle=''});
 
  ItemModel.empty() : id = '', title = '', subtitle = '';

  Map<String, String> toJson() {
    return {
      'id': id,
      'title': title,
    };
  }

  factory ItemModel.fromJson(Map<String, dynamic> json) {
    return ItemModel(
      json['id'] ?? '',
      json['title'] ?? '',
    );
  }


  MetadataEntity toMetadataEntity(String type) {
    return MetadataEntity(
      id: '$id-$type',
      parentId: subtitle,
      name: title,
      type: type,
    );
  }

  factory ItemModel.fromMetadataEntity(MetadataEntity entity) {
    return ItemModel(
      entity.id.split("-").first,
      entity.name,
      subtitle: entity.parentId,
    );
  }


  @override
  String toString() {
    return title;
  }
}
