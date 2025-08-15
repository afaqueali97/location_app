
import 'package:floor/floor.dart';

@entity
class ASCEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int currentSectionId;

  ASCEntity(
      this.id,
      this.currentSectionId
      );
}
