import 'package:floor/floor.dart';

@entity
class MetadataEntity {
  @primaryKey
  final String id;
  final String parentId;
  final String name;
  final String type;

  MetadataEntity({
    required this.id,
    required this.parentId,
    required this.name,
    required this.type,
  });

  @override
  String toString() {
    return 'MetadataEntity{id: $id, parentId: $parentId, name: $name, type: $type}';
  }
}
