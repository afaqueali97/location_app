import 'package:floor/floor.dart';

import 'asc_entity.dart';

@Entity(
    tableName: 'GIEntity',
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
class GIEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  @ColumnInfo(name: 'asc_id')
  final int? ascId;

  final String visitDate;
  final String year;
  final String coordinates;
  final String semisCode;
  final String clusterCode;
  final String schoolNamePrefix; // This field is not used in the model
  final String yearOfEstablishment;
  final String phone;
  final String presentAddress;
  final String district;
  final String taluka;
  final String uc;
  final String region; // This field is not used in the model
  final String village;
  final String deh;
  final String tappa;
  final String nationalAssembly;
  final String provincialAssembly;
  final String visibleLocation;
  final String location;
  final String schoolLocation;
  final String level;
  final String gender;
  final String shift;
  final String schoolAdministration;
  final String schoolDetail;
  final String isBranchSchool;
  final String isCampusSchool;
  final String isAdoptedSchool;
  final String isClusterHubSchool;
  final String adjacentSchools;
  final String noOfSEFSchool;
  final String noOfPrivateSchool;

  GIEntity({
    this.id,
    this.ascId,
    required this.visitDate,
    required this.year,
    required this.coordinates,
    required this.semisCode,
    required this.clusterCode,
    required this.schoolNamePrefix ,
    required this.yearOfEstablishment,
    required this.phone,
    required this.presentAddress,
    required this.village,
    required this.district,
    required this.taluka,
    required this.uc,
    required this.region,
    required this.deh,
    required this.tappa,
    required this.nationalAssembly,
    required this.provincialAssembly,
    required this.visibleLocation,
    required this.location,
    required this.schoolLocation,
    required this.level,
    required this.gender,
    required this.shift,
    required this.schoolAdministration,
    required this.schoolDetail,
    required this.isBranchSchool,
    required this.isCampusSchool,
    required this.isAdoptedSchool,
    required this.isClusterHubSchool,
    required this.adjacentSchools,
    required this.noOfSEFSchool,
    required this.noOfPrivateSchool,
  });

}