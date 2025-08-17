import '../../local_db/entities/school/asc_section_b_entity.dart';

class AscSectionBModel{
  int? id;
  int? ascId;
  String totalArea = '';
  String totalRooms = '';
  String totalClassRooms = '';
  String primary = '';
  String postPrimary = '';
  String sharedBuildingSemisId = '';
  String buildingAvailability = '';
  String buildingOwnership = '';
  String buildingOwnershipOtherSpecify = '';
  String isSchoolSecurityType = '';
  String typeOfBuilding = '';
  String buildingCondition = '';
  String isSchoolMainGate = '';
  String ifHasSecurity = '';
  String ifHasSecurityOtherSpecify = '';
  String hasRoomFacilities = '';

  AscSectionBModel();

  AscSectionBModel.nammed({
    this.id,
    this.ascId,
    this.totalArea = '',
    this.totalRooms = '',
    this.totalClassRooms = '',
    this.primary = '',
    this.postPrimary = '',
    this.sharedBuildingSemisId = '',
    this.buildingAvailability = '',
    this.buildingOwnership = '',
    this.buildingOwnershipOtherSpecify = '',
    this.isSchoolSecurityType = '',
    this.typeOfBuilding = '',
    this.buildingCondition = '',
    this.isSchoolMainGate = '',
    this.ifHasSecurity = '',
    this.ifHasSecurityOtherSpecify = '',
    this.hasRoomFacilities = '',
  });

  bool get isEmpty =>
      totalArea.isEmpty &&
          // totalRooms.isEmpty &&
          totalClassRooms.isEmpty &&
          primary.isEmpty &&
          postPrimary.isEmpty &&
          sharedBuildingSemisId.isEmpty &&
          buildingAvailability.isEmpty &&
          buildingOwnership.isEmpty &&
          isSchoolSecurityType.isEmpty &&
          typeOfBuilding.isEmpty &&
          buildingCondition.isEmpty &&
          isSchoolMainGate.isEmpty &&
          ifHasSecurity.isEmpty &&
          hasRoomFacilities.isEmpty;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'asc_id': ascId,
      'total_area': totalArea,
      'total_rooms': totalRooms,
      'total_class_rooms': totalClassRooms,
      'primary': primary,
      'post_primary': postPrimary,
      'shared_building_semis_id': sharedBuildingSemisId,
      'building_availability': buildingAvailability,
      'building_ownership': buildingOwnership,
      'building_ownership_other_specify': buildingOwnershipOtherSpecify,
      'is_school_security_type': isSchoolSecurityType,
      'type_of_building': typeOfBuilding,
      'building_condition': buildingCondition,
      'is_school_main_gate': isSchoolMainGate,
      'if_has_security': ifHasSecurity,
      'if_has_security_other_specify': ifHasSecurityOtherSpecify,
      'has_room_facilities': hasRoomFacilities,
    };
  }

  factory AscSectionBModel.fromJson(Map<String, dynamic> json) {
    return AscSectionBModel.nammed(
      id: json['id'],
      ascId: json['asc_id'],
      totalArea: json['total_area'] ?? '',
      totalRooms: json['total_rooms'] ?? '',
      totalClassRooms: json['total_class_rooms'] ?? '',
      primary: json['primary'] ?? '',
      postPrimary: json['post_primary'] ?? '',
      sharedBuildingSemisId: json['shared_building_semis_id'] ?? '',
      buildingAvailability: json['building_availability'] ?? '',
      buildingOwnership: json['building_ownership'] ?? '',
      buildingOwnershipOtherSpecify: json['building_ownership_other_specify'] ?? '',
      isSchoolSecurityType: json['is_school_security_type'] ?? '',
      typeOfBuilding: json['type_of_building'] ?? '',
      buildingCondition: json['building_condition'] ?? '',
      isSchoolMainGate: json['is_school_main_gate'] ?? '',
      ifHasSecurity: json['if_has_security'] ?? '',
      ifHasSecurityOtherSpecify: json['if_has_security_other_specify'] ?? '',
      hasRoomFacilities: json['has_room_facilities'] ?? '',
    );
  }

  factory AscSectionBModel.fromEntity(AscSectionBEntity entity) {
    return AscSectionBModel.nammed(
      id: entity.id,
      ascId: entity.ascId,
      totalArea: entity.totalArea,
      totalRooms: entity.totalRooms,
      totalClassRooms: entity.totalClassRooms,
      primary: entity.primary,
      postPrimary: entity.postPrimary,
      sharedBuildingSemisId: entity.sharedBuildingSemisId,
      buildingAvailability: entity.buildingAvailability,
      buildingOwnership: entity.buildingOwnership,
      buildingOwnershipOtherSpecify: entity.buildingOwnershipOtherSpecify,
      isSchoolSecurityType: entity.isSchoolSecurityType,
      typeOfBuilding: entity.typeOfBuilding,
      buildingCondition: entity.buildingCondition,
      isSchoolMainGate: entity.isSchoolMainGate,
      ifHasSecurity: entity.ifHasSecurity,
      ifHasSecurityOtherSpecify: entity.ifHasSecurityOtherSpecify,
      hasRoomFacilities: entity.hasRoomFacilities,
    );
  }

  AscSectionBEntity toEntity() {
    return AscSectionBEntity(
      id: id,
      ascId: ascId,
      totalArea: totalArea,
      totalRooms: totalRooms,
      totalClassRooms: totalClassRooms,
      primary: primary,
      postPrimary: postPrimary,
      sharedBuildingSemisId: sharedBuildingSemisId,
      buildingAvailability: buildingAvailability,
      buildingOwnership: buildingOwnership,
      buildingOwnershipOtherSpecify: buildingOwnershipOtherSpecify,
      isSchoolSecurityType: isSchoolSecurityType,
      typeOfBuilding: typeOfBuilding,
      buildingCondition: buildingCondition,
      isSchoolMainGate: isSchoolMainGate,
      ifHasSecurity: ifHasSecurity,
      ifHasSecurityOtherSpecify: ifHasSecurityOtherSpecify,
      hasRoomFacilities: hasRoomFacilities,
    );
  }
}