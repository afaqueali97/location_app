import 'package:floor/floor.dart';

import 'asc_entity.dart';


@Entity(
  tableName: 'SectionHEntity',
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
class SectionHEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  @ColumnInfo(name: 'asc_id')
  final int? ascId; // Foreign key to SurveyEntity

  // Teaching staff
  final String governmentMaleTeachers;
  final String governmentFemaleTeachers;
  final String nonGovernmentMaleTeachers;
  final String nonGovernmentFemaleTeachers;
  final String totalTeachers;

  // Non-teaching staff
  final String nonTeachingMaleStaff;
  final String nonTeachingFemaleStaff;
  final String totalNonTeachingStaff;

  const SectionHEntity({
    this.id,
    this.ascId,
    required this.governmentMaleTeachers,
    required this.governmentFemaleTeachers,
    required this.nonGovernmentMaleTeachers,
    required this.nonGovernmentFemaleTeachers,
    required this.totalTeachers,
    required this.nonTeachingMaleStaff,
    required this.nonTeachingFemaleStaff,
    required this.totalNonTeachingStaff,
  });
}
