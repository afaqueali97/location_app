import 'package:floor/floor.dart';
import 'package:rsu_mobile/local_db/entities/wash/wash_entity.dart';

@Entity(tableName: 'WashSanitationEntity', foreignKeys: [
  ForeignKey(
    childColumns: ['wash_id'],
    parentColumns: ['id'],
    entity: WashEntity,
    onDelete: ForeignKeyAction.cascade,
  )
], indices: [
  Index(value: ['wash_id'], unique: true)
])
class WashSanitationEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  @ColumnInfo(name: 'wash_id')
  final int? washId; // Foreign key to WashEntity

  final String number;

  final String typeOfToiletFacility;
  final String waterStatus;
  final String nonFunctional;
  final String numberOfHHsServedByTheToiletFacility;
  final String ownership;
  final String yearOfConstruction;
  final String accessibility;
  final String culturalAndGenderAppropriateness;
  final String hasPitLatrinesOrSepticTanksBeenEmptied;
  final String pitOrSepticEmptyingInfo;
  final String emptiedToTreatmentPlant;
  final String buriedInCoveredPit;
  final String buriedInCoveredPitByHH;
  final String disposedInOpenOrUncoveredArea;
  final String other;
  final String toiletFacilityWasAffectedByTheFloods;
  final String functionalHandWashingAccess;
  final String soapAvailable;

  const WashSanitationEntity({
    this.id,
    this.washId,
    required this.number,
    required this.typeOfToiletFacility,
    required this.waterStatus,
    required this.nonFunctional,
    required this.numberOfHHsServedByTheToiletFacility,
    required this.ownership,
    required this.yearOfConstruction,
    required this.accessibility,
    required this.culturalAndGenderAppropriateness,
    required this.hasPitLatrinesOrSepticTanksBeenEmptied,
    required this.pitOrSepticEmptyingInfo,
    required this.emptiedToTreatmentPlant,
    required this.buriedInCoveredPit,
    required this.buriedInCoveredPitByHH,
    required this.disposedInOpenOrUncoveredArea,
    required this.other,
    required this.toiletFacilityWasAffectedByTheFloods,
    required this.functionalHandWashingAccess,
    required this.soapAvailable,
  });
}
