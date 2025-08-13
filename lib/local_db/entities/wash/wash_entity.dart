
import 'package:floor/floor.dart';

@entity
class WashEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int currentSectionId;

  // Relationships with other entities

 /* final int? waterId;
  final int? sanitationId;*/

  WashEntity(
      this.id,
      this.currentSectionId
      /* this.waterId,
      this.sanitationId*/);
}
