import 'package:floor/floor.dart';

import 'asc_entity.dart';

@Entity(
    tableName: 'asc_section_e_entity',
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
class AscSectionEEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  @ColumnInfo(name: 'asc_id')
  final int? ascId;

  String isMinorityStudentsEnrolled;
  String minorityBoysEnrolled;   // ReligionModel JSON
  String minorityGirlsEnrolled;  // ReligionModel JSON

  String hasStudentsWithRefugee;
  String studentsWithRefugee; // GradesModel JSON

  String hasStudentWithSeeingDifficulty;
  String studentsWithSeeingDifficultySome;
  String studentsWithSeeingDifficultyLot;
  String studentsWithSeeingDifficultyAll;

  String hasStudentsWithHearingDifficulty;
  String studentsWithHearingDifficultySome;
  String studentsWithHearingDifficultyLot;
  String studentsWithHearingDifficultyAll;

  String hasStudentsWithWalkingDifficulty;
  String studentsWithWalkingDifficultySome;
  String studentsWithWalkingDifficultyLot;
  String studentsWithWalkingDifficultyAll;

  String hasStudentsWithRememberingDifficulty;
  String studentsWithRememberingDifficultySome;
  String studentsWithRememberingDifficultyLot;
  String studentsWithRememberingDifficultyAll;

  String hasTeachersTrainedForSpecialChildren;

  String receivedSpecialChildrenLearningMaterial;
  String specialChildrenLearningMaterialSpecify;

  String studentsWithAgeThree;
  String studentsWithAgeFour;
  String studentsWithAgeFive;
  String studentsWithAgeSix;
  String studentsWithAgeSeven;
  String studentsWithAgeEight;
  String studentsWithAgeNine;
  String studentsWithAgeTen;
  String studentsWithAgeEleven;
  String studentsWithAgeTwelve;
  String studentsWithAgeThirteen;
  String studentsWithAgeFourteen;
  String studentsWithAgeFifteen;
  String studentsWithAgeSixteen;

  AscSectionEEntity({
    this.ascId,
    this.id,
    this.isMinorityStudentsEnrolled = '',
    this.minorityBoysEnrolled = '{}',
    this.minorityGirlsEnrolled = '{}',
    this.hasStudentsWithRefugee = '',
    this.studentsWithRefugee = '{}',
    this.hasStudentWithSeeingDifficulty = '',
    this.studentsWithSeeingDifficultySome = '{}',
    this.studentsWithSeeingDifficultyLot = '{}',
    this.studentsWithSeeingDifficultyAll = '{}',
    this.hasStudentsWithHearingDifficulty = '',
    this.studentsWithHearingDifficultySome = '{}',
    this.studentsWithHearingDifficultyLot = '{}',
    this.studentsWithHearingDifficultyAll = '{}',
    this.hasStudentsWithWalkingDifficulty = '',
    this.studentsWithWalkingDifficultySome = '{}',
    this.studentsWithWalkingDifficultyLot = '{}',
    this.studentsWithWalkingDifficultyAll = '{}',
    this.hasStudentsWithRememberingDifficulty = '',
    this.studentsWithRememberingDifficultySome = '{}',
    this.studentsWithRememberingDifficultyLot = '{}',
    this.studentsWithRememberingDifficultyAll = '{}',
    this.hasTeachersTrainedForSpecialChildren = '',
    this.receivedSpecialChildrenLearningMaterial = '',
    this.specialChildrenLearningMaterialSpecify = '',
    this.studentsWithAgeThree = '{}',
    this.studentsWithAgeFour = '{}',
    this.studentsWithAgeFive = '{}',
    this.studentsWithAgeSix = '{}',
    this.studentsWithAgeSeven = '{}',
    this.studentsWithAgeEight = '{}',
    this.studentsWithAgeNine = '{}',
    this.studentsWithAgeTen = '{}',
    this.studentsWithAgeEleven = '{}',
    this.studentsWithAgeTwelve = '{}',
    this.studentsWithAgeThirteen = '{}',
    this.studentsWithAgeFourteen = '{}',
    this.studentsWithAgeFifteen = '{}',
    this.studentsWithAgeSixteen = '{}',
  });

}
