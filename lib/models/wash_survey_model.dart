/// Created By: Amjad Jamali Created on 13-Aug-2025

import '../local_db/entities/wash/wash_entity.dart';
import '../local_db/entities/wash/wash_info_entity.dart';
import '../local_db/entities/wash/wash_senitation_entity.dart';
import '../local_db/entities/wash/wash_water_entity.dart';


class WashSurveyModel{
  int? id;
  bool isSynced = false;
  int currentSectionId = 0;

  WashInfoModel info = WashInfoModel();
  WashWaterModel water = WashWaterModel();
  WashSanitationModel sanitation = WashSanitationModel();

  WashSurveyModel({this.id});

  Map<String, dynamic> toJson()=>{
    'current_section_id':currentSectionId,
    'id':id,
    'info': info.toJson(),
    'water': water.toJson(),
    'sanitation': sanitation.toJson(),
  };

  factory WashSurveyModel.fromEntity(WashEntity entity) {
    return WashSurveyModel(id: entity.id)
      ..currentSectionId = entity.currentSectionId;
      // ..info = entity.infoId != null ? WashInfoModel.named(id: entity.infoId, washId: entity.id) : WashInfoModel();
    /* ..water = entity.waterId != null ? WashWaterModel.named(id: entity.waterId, washId: entity.id) : WashWaterModel()
      ..sanitation = entity.sanitationId != null ? WashSanitationModel.named(id: entity.sanitationId, washId: entity.id) : WashSanitationModel();
  */
  }

  WashEntity toEntity() {
    return WashEntity(
      id,
      currentSectionId,
      /* water.id,
      sanitation.id,*/
    );
  }

  set saveWashIdToAllNestedModels(int washId) {
    id = washId;
    info.washId = washId;
    water.washId = washId;
    sanitation.washId = washId;
  }

  @override
  String toString() {
    return 'WashSurveyModel{id: $id, isSynced: $isSynced, currentSectionId: $currentSectionId, info: $info, water: $water, sanitation: $sanitation}';
  }
}


class WashInfoModel {
  /// SECTION 1: INFORMATION

  int? id; // for database primary key
  int? washId;
  String roleOfRespondent = '';
  String district = '';
  String districtId = '';
  String taluka = '';
  String talukaId = '';
  String uc = '';
  String ucId = '';
  String deh = '';
  String dehId = '';
  String mission = '';
  String village = '';
  String villageId = '';
  String timeOfInterview = DateTime.now().toString();
  String respondentName = '';
  String contactOfRespondent = '';
  String cnicOfRespondent = '';
  String otherRole = '';

  bool get isEmpty => district.isEmpty &&
  taluka.isEmpty &&
  uc.isEmpty &&
  deh.isEmpty &&
  village.isEmpty;

  WashInfoModel();

  WashInfoModel.named({
    this.id,
    this.washId,
    this.roleOfRespondent = '',
    this.district = '',
    this.districtId = '',
    this.taluka = '',
    this.talukaId = '',
    this.uc = '',
    this.ucId = '',
    this.deh = '',
    this.dehId = '',
    this.mission = '',
    this.village = '',
    this.villageId = '',
    this.timeOfInterview = '',
    this.respondentName = '',
    this.contactOfRespondent = '',
    this.cnicOfRespondent = '',
    this.otherRole = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'washId': washId,
      'roleOfRespondent': roleOfRespondent,
      'district': district,
      'districtId': districtId,
      'taluka': taluka,
      'talukaId': talukaId,
      'uc': uc,
      'ucId': ucId,
      'deh': deh,
      'dehId': dehId,
      'mission': mission,
      'village': village,
      'villageId': villageId,
      'timeOfInterview': timeOfInterview,
      'respondentName': respondentName,
      'contactOfRespondent': contactOfRespondent,
      'cnicOfRespondent': cnicOfRespondent,
      'otherRole': otherRole,
    };
  }

  factory WashInfoModel.fromJson(Map<String, dynamic> json) {
    return WashInfoModel.named(
      id: json['id'] as int?,
      washId: json['washId'] as int?,
      roleOfRespondent: json['roleOfRespondent'] ?? '',
      district: json['district'] ?? '',
      districtId: json['districtId'] ?? false,
      taluka: json['taluka'] ?? '',
      talukaId: json['talukaId'] ?? '',
      uc: json['uc'] ?? '',
      ucId: json['ucId'] ?? '',
      deh: json['deh'] ?? '',
      dehId: json['dehId'] ?? '',
      mission: json['mission'] ?? '',
      village: json['village'] ?? '',
      villageId: json['villageId'] ?? '',
      timeOfInterview: json['timeOfInterview'] ?? '',
      respondentName: json['respondentName'] ?? '',
      contactOfRespondent: json['contactOfRespondent'] ?? '',
      cnicOfRespondent: json['cnicOfRespondent'] ?? '',
      otherRole: json['otherRole'] ?? '',
    );
  }

  factory WashInfoModel.fromEntity(WashInfoEntity entity) {
    return WashInfoModel.named(
      id: entity.id,
      washId: entity.washId,
      roleOfRespondent: entity.roleOfRespondent,
      district: entity.district,
      districtId: entity.districtId,
      taluka: entity.taluka,
      talukaId: entity.talukaId,
      uc: entity.uc,
      ucId: entity.ucId,
      deh: entity.deh,
      dehId: entity.dehId,
      mission: entity.mission,
      village: entity.village,
      villageId: entity.villageId,
      timeOfInterview: entity.timeOfInterview,
      respondentName: entity.respondentName,
      contactOfRespondent: entity.contactOfRespondent,
      cnicOfRespondent: entity.cnicOfRespondent,
      otherRole: entity.otherRole,
    );
  }

  WashInfoEntity toEntity() {
    return WashInfoEntity(
      id: id,
      washId: washId,
      roleOfRespondent: roleOfRespondent,
      district: district,
      districtId: districtId,
      taluka: taluka,
      talukaId: talukaId,
      uc: uc,
      ucId: ucId,
      deh: deh,
      dehId: dehId,
      mission: mission,
      village: village,
      villageId: villageId,
      timeOfInterview: timeOfInterview,
      respondentName: respondentName,
      contactOfRespondent: contactOfRespondent,
      cnicOfRespondent: cnicOfRespondent,
      otherRole: otherRole,
    );
  }

  @override
  String toString() {
    return 'SurveyHHModel{id: $id, washId: $washId, timeOfInterview, $timeOfInterview, roleOfRespondent: $roleOfRespondent, district: $district, districtId: $districtId, taluka: $taluka, talukaId: $talukaId, uc: $uc, ucId: $ucId, Deh: $deh, dehId: $dehId, village: $village, villageId: $villageId, timeOfInterview: $timeOfInterview, respondentName: $respondentName,otherRole: $otherRole, cnicOfRespondent: $cnicOfRespondent, contactOfRespondent: $contactOfRespondent}';
  }
}



class WashWaterModel {
  ///SECTION 2: WATER

  int? id;
  int? washId;
  String number = '';

  String typeOfWaterSource = '';
  String use = '';
  String waterStatus = '';
  String useForIrrigation = '';
  String nonFunctional = '';
  String waterUsedPerHour = '';
  String reliabilityOfWaterSource = '';
  String numberOfHHsServedByWaterSource = '';
  String ownership = '';
  String yearOfInstallation = '';
  String accessibility = '';
  String waterQualityMonitoring = '';
  String waterQuality = '';
  String operationAndMaintenance = '';
  String numberOfPeople = '';
  String rolesOfPeople = '';
  String totalYearlyExpenditure = '';
  String maintenanceFrequency = '';
  String waterFees = '';
  String waterAmount = '';
  String waterPercentage = '';
  String affectedPastFloods = '';
  String otherSourceOfWater = '';
  String otherSourceSpecify = '';
  String otherSourceFunctionality = '';
  String otherSourcePeople = '';
  String pitsOfWater = '';
  String waterborneDisease = '';
  String disposalOfLatrine = '';
  String septicTanks = '';

  bool get isEmpty => number.isEmpty;

  WashWaterModel();
  factory WashWaterModel.fromEntity(WashWaterEntity entity) {
    return WashWaterModel()
      ..id = entity.id
      ..washId = entity.washId
      ..number = entity.number
      ..typeOfWaterSource = entity.typeOfWaterSource
      ..use = entity.use
      ..waterStatus = entity.waterStatus
      ..useForIrrigation = entity.useForIrrigation
      ..nonFunctional = entity.nonFunctional
      ..waterUsedPerHour = entity.waterUsedPerHour
      ..reliabilityOfWaterSource = entity.reliabilityOfWaterSource
      ..numberOfHHsServedByWaterSource = entity.numberOfHHsServedByWaterSource
      ..ownership = entity.ownership
      ..yearOfInstallation = entity.yearOfInstallation
      ..accessibility = entity.accessibility
      ..waterQualityMonitoring = entity.waterQualityMonitoring
      ..waterQuality = entity.waterQuality
      ..operationAndMaintenance = entity.operationAndMaintenance
      ..numberOfPeople = entity.numberOfPeople
      ..rolesOfPeople = entity.rolesOfPeople
      ..totalYearlyExpenditure = entity.totalYearlyExpenditure
      ..maintenanceFrequency = entity.maintenanceFrequency
      ..waterFees = entity.waterFees
      ..waterAmount = entity.waterAmount
      ..waterPercentage = entity.waterPercentage
      ..affectedPastFloods = entity.affectedPastFloods
      ..otherSourceOfWater = entity.otherSourceOfWater
      ..otherSourceSpecify = entity.otherSourceSpecify
      ..otherSourceFunctionality = entity.otherSourceFunctionality
      ..otherSourcePeople = entity.otherSourcePeople
      ..pitsOfWater = entity.pitsOfWater
      ..waterborneDisease = entity.waterborneDisease
      ..disposalOfLatrine = entity.disposalOfLatrine
      ..septicTanks = entity.septicTanks;
  }

  WashWaterEntity toEntity() {
    return WashWaterEntity(
      id: id,
      washId: washId,
      number: number,
      typeOfWaterSource: typeOfWaterSource,
      use: use,
      waterStatus: waterStatus,
      useForIrrigation: useForIrrigation,
      nonFunctional: nonFunctional,
      waterUsedPerHour: waterUsedPerHour,
      reliabilityOfWaterSource: reliabilityOfWaterSource,
      numberOfHHsServedByWaterSource: numberOfHHsServedByWaterSource,
      ownership: ownership,
      yearOfInstallation: yearOfInstallation,
      accessibility: accessibility,
      waterQualityMonitoring: waterQualityMonitoring,
      waterQuality: waterQuality,
      operationAndMaintenance: operationAndMaintenance,
      numberOfPeople: numberOfPeople,
      rolesOfPeople: rolesOfPeople,
      totalYearlyExpenditure: totalYearlyExpenditure,
      maintenanceFrequency: maintenanceFrequency,
      waterFees: waterFees,
      waterAmount: waterAmount,
      waterPercentage: waterPercentage,
      affectedPastFloods: affectedPastFloods,
      otherSourceOfWater: otherSourceOfWater,
      otherSourceSpecify: otherSourceSpecify,
      otherSourceFunctionality: otherSourceFunctionality,
      otherSourcePeople: otherSourcePeople,
      pitsOfWater: pitsOfWater,
      waterborneDisease: waterborneDisease,
      disposalOfLatrine: disposalOfLatrine,
      septicTanks: septicTanks,
    );
  }

  factory WashWaterModel.fromJson(Map<String, dynamic> json) {
    return WashWaterModel()
      ..id = json['id'] as int?
      ..washId = json['washId'] as int?
      ..number = json['number'] ?? ''
      ..typeOfWaterSource = json['typeOfWaterSource'] ?? ''
      ..use = json['use'] ?? ''
      ..waterStatus = json['waterStatus'] ?? ''
      ..useForIrrigation = json['useForIrrigation'] ?? ''
      ..nonFunctional = json['nonFunctional'] ?? ''
      ..waterUsedPerHour = json['waterUsedPerHour'] ?? ''
      ..reliabilityOfWaterSource = json['reliabilityOfWaterSource'] ?? ''
      ..numberOfHHsServedByWaterSource =
          json['numberOfHHsServedByWaterSource'] ?? ''
      ..ownership = json['ownership'] ?? ''
      ..yearOfInstallation = json['yearOfInstallation'] ?? ''
      ..accessibility = json['accessibility'] ?? ''
      ..waterQualityMonitoring = json['waterQualityMonitoring'] ?? ''
      ..waterQuality = json['waterQuality'] ?? ''
      ..operationAndMaintenance = json['operationAndMaintenance'] ?? ''
      ..numberOfPeople = json['numberOfPeople'] ?? ''
      ..rolesOfPeople = json['rolesOfPeople'] ?? ''
      ..totalYearlyExpenditure = json['totalYearlyExpenditure'] ?? ''
      ..maintenanceFrequency = json['maintenanceFrequency'] ?? ''
      ..waterFees = json['waterFees'] ?? ''
      ..waterAmount = json['waterAmount'] ?? ''
      ..waterPercentage = json['waterPercentage'] ?? ''
      ..affectedPastFloods = json['affectedPastFloods'] ?? ''
      ..otherSourceOfWater = json['otherSourceOfWater'] ?? ''
      ..otherSourceSpecify = json['otherSourceSpecify'] ?? ''
      ..otherSourceFunctionality = json['otherSourceFunctionality'] ?? ''
      ..otherSourcePeople = json['otherSourcePeople'] ?? ''
      ..pitsOfWater = json['pitsOfWater'] ?? ''
      ..waterborneDisease = json['waterborneDisease'] ?? ''
      ..disposalOfLatrine = json['disposalOfLatrine'] ?? ''
      ..septicTanks = json['septicTanks'] ?? '';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'washId': washId,
      'number': number,
      'typeOfWaterSource': typeOfWaterSource,
      'use': use,
      'waterStatus': waterStatus,
      'useForIrrigation': useForIrrigation,
      if (nonFunctional.isNotEmpty) 'nonFunctional': nonFunctional,
      if (waterUsedPerHour.isNotEmpty) 'waterUsedPerHour': waterUsedPerHour,
      'reliabilityOfWaterSource': reliabilityOfWaterSource,
      'numberOfHHsServedByWaterSource': numberOfHHsServedByWaterSource,
      'ownership': ownership,
      'yearOfInstallation': yearOfInstallation,
      'accessibility': accessibility,
      'waterQualityMonitoring': waterQualityMonitoring,
      'waterQuality': waterQuality,
      'operationAndMaintenance': operationAndMaintenance,
      if (numberOfPeople.isNotEmpty) 'numberOfPeople': numberOfPeople,
      if (rolesOfPeople.isNotEmpty) 'rolesOfPeople': rolesOfPeople,
      if (totalYearlyExpenditure.isNotEmpty)
        'totalYearlyExpenditure': totalYearlyExpenditure,
      'maintenanceFrequency': maintenanceFrequency,
      'waterFees': waterFees,
      if (waterAmount.isNotEmpty) 'waterAmount': waterAmount,
      if (waterPercentage.isNotEmpty) 'waterPercentage': waterPercentage,
      'affectedPastFloods': affectedPastFloods,
      'otherSourceOfWater': otherSourceOfWater,
      if (otherSourceSpecify.isNotEmpty)
        'otherSourceSpecify': otherSourceSpecify,
      if (otherSourceFunctionality.isNotEmpty)
        'otherSourceFunctionality': otherSourceFunctionality,
      if (otherSourcePeople.isNotEmpty) 'otherSourcePeople': otherSourcePeople,
      'pitsOfWater': pitsOfWater,
      'waterborneDisease': waterborneDisease,
      'disposalOfLatrine': disposalOfLatrine,
      'septicTanks': septicTanks,
    };
  }

  @override
  String toString() {
    return 'WashWaterModel{id: $id, washId: $washId, number: $number}';
  }
}

///Drainage
class WashSanitationModel {
  ///SECTION 3: SANITATION

  int? id;
  int? washId;
  String number = '';

  String typeOfToiletFacility = '';
  String waterStatus = '';
  String nonFunctional = '';
  String numberOfHHsServedByTheToiletFacility = '';
  String ownership = '';
  String yearOfConstruction = '';
  String accessibility = '';
  String culturalAndGenderAppropriateness = '';
  String hasPitLatrinesOrSepticTanksBeenEmptied = '';
  String pitOrSepticEmptyingInfo = '';
  String emptiedToTreatmentPlant = '';
  String buriedInCoveredPit = '';
  String buriedInCoveredPitByHH = '';
  String disposedInOpenOrUncoveredArea = '';
  String other = '';
  String toiletFacilityWasAffectedByTheFloods = '';
  String functionalHandWashingAccess = '';
  String soapAvailable = '';

  bool get isEmpty => number.isEmpty;

  WashSanitationModel();

  factory WashSanitationModel.fromEntity(WashSanitationEntity entity) {
    return WashSanitationModel()
      ..id = entity.id
      ..washId = entity.washId
      ..number = entity.number
      ..typeOfToiletFacility = entity.typeOfToiletFacility
      ..waterStatus = entity.waterStatus
      ..nonFunctional = entity.nonFunctional
      ..numberOfHHsServedByTheToiletFacility =
          entity.numberOfHHsServedByTheToiletFacility
      ..ownership = entity.ownership
      ..yearOfConstruction = entity.yearOfConstruction
      ..accessibility = entity.accessibility
      ..culturalAndGenderAppropriateness =
          entity.culturalAndGenderAppropriateness
      ..hasPitLatrinesOrSepticTanksBeenEmptied =
          entity.hasPitLatrinesOrSepticTanksBeenEmptied
      ..pitOrSepticEmptyingInfo = entity.pitOrSepticEmptyingInfo
      ..emptiedToTreatmentPlant = entity.emptiedToTreatmentPlant
      ..buriedInCoveredPit = entity.buriedInCoveredPit
      ..buriedInCoveredPitByHH = entity.buriedInCoveredPitByHH
      ..disposedInOpenOrUncoveredArea = entity.disposedInOpenOrUncoveredArea
      ..other = entity.other
      ..toiletFacilityWasAffectedByTheFloods =
          entity.toiletFacilityWasAffectedByTheFloods
      ..functionalHandWashingAccess = entity.functionalHandWashingAccess
      ..soapAvailable = entity.soapAvailable;
  }

  WashSanitationEntity toEntity() {
    return WashSanitationEntity(
      id: id,
      washId: washId,
      number: number,
      typeOfToiletFacility: typeOfToiletFacility,
      waterStatus: waterStatus,
      nonFunctional: nonFunctional,
      numberOfHHsServedByTheToiletFacility:
          numberOfHHsServedByTheToiletFacility,
      ownership: ownership,
      yearOfConstruction: yearOfConstruction,
      accessibility: accessibility,
      culturalAndGenderAppropriateness: culturalAndGenderAppropriateness,
      hasPitLatrinesOrSepticTanksBeenEmptied:
          hasPitLatrinesOrSepticTanksBeenEmptied,
      pitOrSepticEmptyingInfo: pitOrSepticEmptyingInfo,
      emptiedToTreatmentPlant: emptiedToTreatmentPlant,
      buriedInCoveredPit: buriedInCoveredPit,
      buriedInCoveredPitByHH: buriedInCoveredPitByHH,
      disposedInOpenOrUncoveredArea: disposedInOpenOrUncoveredArea,
      other: other,
      toiletFacilityWasAffectedByTheFloods:
          toiletFacilityWasAffectedByTheFloods,
      functionalHandWashingAccess: functionalHandWashingAccess,
      soapAvailable: soapAvailable,
    );
  }

  factory WashSanitationModel.fromJson(Map<String, dynamic> json) {
    return WashSanitationModel()
      ..id = json['id'] as int?
      ..washId = json['washId'] as int?
      ..number = json['number'] ?? ''
      ..typeOfToiletFacility = json['typeOfToiletFacility'] ?? ''
      ..waterStatus = json['waterStatus'] ?? ''
      ..nonFunctional = json['nonFunctional'] ?? ''
      ..numberOfHHsServedByTheToiletFacility =
          json['numberOfHHsServedByTheToiletFacility'] ?? ''
      ..ownership = json['ownership'] ?? ''
      ..yearOfConstruction = json['yearOfConstruction'] ?? ''
      ..accessibility = json['accessibility'] ?? ''
      ..culturalAndGenderAppropriateness =
          json['culturalAndGenderAppropriateness'] ?? ''
      ..hasPitLatrinesOrSepticTanksBeenEmptied =
          json['hasPitLatrinesOrSepticTanksBeenEmptied'] ?? ''
      ..pitOrSepticEmptyingInfo = json['pitOrSepticEmptyingInfo'] ?? ''
      ..emptiedToTreatmentPlant = json['emptiedToTreatmentPlant'] ?? ''
      ..buriedInCoveredPit = json['buriedInCoveredPit'] ?? ''
      ..buriedInCoveredPitByHH = json['buriedInCoveredPitByHH'] ?? ''
      ..disposedInOpenOrUncoveredArea =
          json['disposedInOpenOrUncoveredArea'] ?? ''
      ..other = json['other'] ?? ''
      ..toiletFacilityWasAffectedByTheFloods =
          json['toiletFacilityWasAffectedByTheFloods'] ?? ''
      ..functionalHandWashingAccess = json['functionalHandWashingAccess'] ?? ''
      ..soapAvailable = json['soapAvailable'] ?? '';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'washId': washId,
      'number': number,
      'typeOfToiletFacility': typeOfToiletFacility,
      'waterStatus': waterStatus,
      if (nonFunctional.isNotEmpty) 'nonFunctional': nonFunctional,
      'numberOfHHsServedByTheToiletFacility':
          numberOfHHsServedByTheToiletFacility,
      'ownership': ownership,
      'yearOfConstruction': yearOfConstruction,
      'accessibility': accessibility,
      'culturalAndGenderAppropriateness': culturalAndGenderAppropriateness,
      if (hasPitLatrinesOrSepticTanksBeenEmptied.isNotEmpty)
        'hasPitLatrinesOrSepticTanksBeenEmptied':
            hasPitLatrinesOrSepticTanksBeenEmptied,
      'pitOrSepticEmptyingInfo': pitOrSepticEmptyingInfo,
      if (emptiedToTreatmentPlant.isNotEmpty)
        'emptiedToTreatmentPlant': emptiedToTreatmentPlant,
      if (buriedInCoveredPit.isNotEmpty)
        'buriedInCoveredPit': buriedInCoveredPit,
      if (buriedInCoveredPitByHH.isNotEmpty)
        'buriedInCoveredPitByHH': buriedInCoveredPitByHH,
      if (disposedInOpenOrUncoveredArea.isNotEmpty)
        'disposedInOpenOrUncoveredArea': disposedInOpenOrUncoveredArea,
      if (other.isNotEmpty) 'other': other,
      'toiletFacilityWasAffectedByTheFloods':
          toiletFacilityWasAffectedByTheFloods,
      'functionalHandWashingAccess': functionalHandWashingAccess,
      'soapAvailable': soapAvailable,
    };
  }

  @override
  String toString() {
    return 'WashSanitationModel{id: $id, washId: $washId, number: $number}';
  }
}
