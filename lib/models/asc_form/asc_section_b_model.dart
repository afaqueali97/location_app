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
  String isSchoolSecurityType = '';
  String typeOfBuilding = '';
  String buildingCondition = '';
  String isSchoolMainGate = '';
  String ifHasSecurity = '';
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
    this.isSchoolSecurityType = '',
    this.typeOfBuilding = '',
    this.buildingCondition = '',
    this.isSchoolMainGate = '',
    this.ifHasSecurity = '',
    this.hasRoomFacilities = '',
  });

  bool get isEmpty =>
      totalArea.isEmpty &&
          totalRooms.isEmpty &&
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
      'is_school_security_type': isSchoolSecurityType,
      'type_of_building': typeOfBuilding,
      'building_condition': buildingCondition,
      'is_school_main_gate': isSchoolMainGate,
      'if_has_security': ifHasSecurity,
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
      isSchoolSecurityType: json['is_school_security_type'] ?? '',
      typeOfBuilding: json['type_of_building'] ?? '',
      buildingCondition: json['building_condition'] ?? '',
      isSchoolMainGate: json['is_school_main_gate'] ?? '',
      ifHasSecurity: json['if_has_security'] ?? '',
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
      isSchoolSecurityType: entity.isSchoolSecurityType,
      typeOfBuilding: entity.typeOfBuilding,
      buildingCondition: entity.buildingCondition,
      isSchoolMainGate: entity.isSchoolMainGate,
      ifHasSecurity: entity.ifHasSecurity,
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
      isSchoolSecurityType: isSchoolSecurityType,
      typeOfBuilding: typeOfBuilding,
      buildingCondition: buildingCondition,
      isSchoolMainGate: isSchoolMainGate,
      ifHasSecurity: ifHasSecurity,
      hasRoomFacilities: hasRoomFacilities,
    );
  }
}