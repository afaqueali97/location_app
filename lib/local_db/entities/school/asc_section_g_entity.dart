import 'package:floor/floor.dart';

import 'asc_entity.dart';


@Entity(
  tableName: 'AscSectionGEntity',
  foreignKeys: [
    ForeignKey(
      childColumns: ['asc_id'],
      parentColumns: ['id'],
      entity: ASCEntity,
      onDelete: ForeignKeyAction.cascade,
    )
  ],
  indices: [
    Index(value: ['asc_id'], unique: true)
  ],
)
class AscSectionGEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  @ColumnInfo(name: 'asc_id')
  final int? ascId; // Foreign key to SurveyEntity

  final String schoolAttackedDuringYear;
  final String noOfAttacks;
  final String victimOfAttack;
  final String incidentRegisteredWithPolice;
  final String anyIncidenceOfCorporalPunishment;
  final String noOfComplaints;
  final String corporalPunishmentReported;

  const AscSectionGEntity({
    this.id,
    this.ascId,
    required this.schoolAttackedDuringYear,
    required this.noOfAttacks,
    required this.victimOfAttack,
    required this.incidentRegisteredWithPolice,
    required this.anyIncidenceOfCorporalPunishment,
    required this.noOfComplaints,
    required this.corporalPunishmentReported,
  });
}
