import 'package:floor/floor.dart';

import 'asc_entity.dart';

@Entity(
    tableName: 'asc_section_d_entity',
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
class AscSectionDEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  @ColumnInfo(name: 'asc_id')
  final int? ascId;


  final String studentsWithBirthCertificate;
  final String studentsWithBForm;

  final String classOneWithEceLastYear;
  final String classOneWithKachiLastYear;

  final String sindhiMediumEnrollment;
  final String urduMediumEnrollment;
  final String englishMediumEnrollment;

  // GradesModels as JSON
  final String boysSindhi;
  final String girlsSindhi;
  final String totalSindhi;
  final String muslimSindhi;
  final String nonMuslimSindhi;

  final String boysUrdu;
  final String girlsUrdu;
  final String totalUrdu;
  final String muslimUrdu;
  final String nonMuslimUrdu;

  final String boysEnglish;
  final String girlsEnglish;
  final String totalEnglish;
  final String muslimEnglish;
  final String nonMuslimEnglish;

  final String urduMotherTongue;
  final String sindhiMotherTongue;

  final String repeaterBoys;
  final String repeaterGirls;

  final String totalRepeaters;

  AscSectionDEntity({
    this.id,
    this.ascId,
    required this.studentsWithBirthCertificate,
    required this.studentsWithBForm,
    required this.classOneWithEceLastYear,
    required this.classOneWithKachiLastYear,
    required this.sindhiMediumEnrollment,
    required this.urduMediumEnrollment,
    required this.englishMediumEnrollment,
    required this.boysSindhi,
    required this.girlsSindhi,
    required this.totalSindhi,
    required this.muslimSindhi,
    required this.nonMuslimSindhi,
    required this.boysUrdu,
    required this.girlsUrdu,
    required this.totalUrdu,
    required this.muslimUrdu,
    required this.nonMuslimUrdu,
    required this.boysEnglish,
    required this.girlsEnglish,
    required this.totalEnglish,
    required this.muslimEnglish,
    required this.nonMuslimEnglish,
    required this.urduMotherTongue,
    required this.sindhiMotherTongue,
    required this.repeaterBoys,
    required this.repeaterGirls,
    required this.totalRepeaters,
  });

}