import 'package:floor/floor.dart';
import 'package:rsu_mobile/local_db/entities/wash/wash_entity.dart';

@Entity(
    tableName: 'WashInfoEntity',
    foreignKeys: [
      ForeignKey(
        childColumns: ['wash_id'],
        parentColumns: ['id'],
        entity: WashEntity,
        onDelete: ForeignKeyAction.cascade,
      )
    ],
    indices: [Index(value: ['wash_id'], unique: true)]
)
class WashInfoEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  @ColumnInfo(name: 'wash_id')
  final int? washId;

  final String roleOfRespondent;
  final String district;
  final String districtId;
  final String taluka;
  final String talukaId;
  final String uc;
  final String ucId;
  final String deh;
  final String dehId;
  final String mission;
  final String village;
  final String villageId;
  final String timeOfInterview;
  final String respondentName;
  final String contactOfRespondent;
  final String cnicOfRespondent;
  final String otherRole;

  WashInfoEntity({
    this.id,
    this.washId,
    required this.district,
    required this.districtId,
    required this.taluka,
    required this.talukaId,
    required this.uc,
    required this.ucId,
    required this.deh,
    required this.dehId,
    required this.mission,
    required this.village,
    required this.villageId,
    required this.timeOfInterview,
    required this.respondentName,
    required this.contactOfRespondent,
    required this.cnicOfRespondent,
    required this.roleOfRespondent,
    required this.otherRole,
  });

}