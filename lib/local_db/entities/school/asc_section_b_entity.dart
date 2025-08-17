import 'package:floor/floor.dart';

import 'asc_entity.dart';

@Entity(
    tableName: 'asc_section_b_entity',
    foreignKeys: [
      ForeignKey(
        childColumns: ['asc_id'],
        parentColumns: ['id'],
        entity: ASCEntity,
        onDelete: ForeignKeyAction.cascade,
      )
    ],
    indices: [Index(value: ['asc_id'], unique: true)]
)
class AscSectionBEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  @ColumnInfo(name: 'asc_id')
  final int? ascId;
  final String totalArea;
  final String totalRooms;
  final String totalClassRooms;
  final String primary;
  final String postPrimary;
  final String sharedBuildingSemisId;
  final String buildingAvailability;
  final String buildingOwnership;
  final String buildingOwnershipOtherSpecify;
  final String isSchoolSecurityType;
  final String typeOfBuilding;
  final String buildingCondition;
  final String isSchoolMainGate;
  final String ifHasSecurity;
  final String ifHasSecurityOtherSpecify;
  final String hasRoomFacilities;

  AscSectionBEntity({
    this.id,
    this.ascId,
    required this.totalArea,
    required this.totalRooms,
    required this.totalClassRooms,
    required this.primary,
    required this.postPrimary,
    required this.sharedBuildingSemisId,
    required this.buildingAvailability,
    required this.buildingOwnership,
    required this.buildingOwnershipOtherSpecify,
    required this.isSchoolSecurityType,
    required this.typeOfBuilding,
    required this.buildingCondition,
    required this.isSchoolMainGate,
    required this.ifHasSecurity,
    required this.ifHasSecurityOtherSpecify,
    required this.hasRoomFacilities,
  });
}