/// Created By: Amjad Jamali Created on 13-Aug-2025
import 'package:floor/floor.dart';
import 'package:rsu_mobile/local_db/entities/wash/wash_entity.dart';

@Entity(tableName: 'WashWaterEntity', foreignKeys: [
  ForeignKey(
    childColumns: ['wash_id'],
    parentColumns: ['id'],
    entity: WashEntity,
    onDelete: ForeignKeyAction.cascade,
  )
], indices: [
  Index(value: ['wash_id'], unique: true)
])
class WashWaterEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  @ColumnInfo(name: 'wash_id')
  final int? washId; // Foreign key to WashEntity

  final String number;

  final String typeOfWaterSource;
  final String use;
  final String waterStatus;
  final String useForIrrigation;
  final String nonFunctional;
  final String waterUsedPerHour;
  final String reliabilityOfWaterSource;
  final String numberOfHHsServedByWaterSource;
  final String ownership;
  final String yearOfInstallation;
  final String accessibility;
  final String waterQualityMonitoring;
  final String waterQuality;
  final String operationAndMaintenance;
  final String numberOfPeople;
  final String rolesOfPeople;
  final String totalYearlyExpenditure;
  final String maintenanceFrequency;
  final String waterFees;
  final String waterAmount;
  final String waterPercentage;
  final String affectedPastFloods;
  final String otherSourceOfWater;
  final String otherSourceSpecify;
  final String otherSourceFunctionality;
  final String otherSourcePeople;
  final String pitsOfWater;
  final String waterborneDisease;
  final String disposalOfLatrine;
  final String septicTanks;

  const WashWaterEntity({
    this.id,
    this.washId,
    required this.number,
    required this.typeOfWaterSource,
    required this.use,
    required this.waterStatus,
    required this.useForIrrigation,
    required this.nonFunctional,
    required this.waterUsedPerHour,
    required this.reliabilityOfWaterSource,
    required this.numberOfHHsServedByWaterSource,
    required this.ownership,
    required this.yearOfInstallation,
    required this.accessibility,
    required this.waterQualityMonitoring,
    required this.waterQuality,
    required this.operationAndMaintenance,
    required this.numberOfPeople,
    required this.rolesOfPeople,
    required this.totalYearlyExpenditure,
    required this.maintenanceFrequency,
    required this.waterFees,
    required this.waterAmount,
    required this.waterPercentage,
    required this.affectedPastFloods,
    required this.otherSourceOfWater,
    required this.otherSourceSpecify,
    required this.otherSourceFunctionality,
    required this.otherSourcePeople,
    required this.pitsOfWater,
    required this.waterborneDisease,
    required this.disposalOfLatrine,
    required this.septicTanks,
  });
}
