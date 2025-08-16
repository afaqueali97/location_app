import 'package:rsu_mobile/local_db/entities/school/asc_section_g_entity.dart';

class AscSectionGModel {
  /// SECTION G – ATTACKS ON SCHOOL AND CORPORAL PUNISHMENT

  int? id;
  int? ascId;

  String schoolAttackedDuringYear = '';
  String noOfAttacks = '';
  String victimOfAttack = '';
  String incidentRegisteredWithPolice = '';
  String anyIncidenceOfCorporalPunishment = '';
  String noOfComplaints = '';
  String corporalPunishmentReported = '';

  AscSectionGModel();

  bool get isEmpty =>
          schoolAttackedDuringYear.isEmpty &&
          noOfAttacks.isEmpty &&
          victimOfAttack.isEmpty &&
          incidentRegisteredWithPolice.isEmpty &&
          anyIncidenceOfCorporalPunishment.isEmpty &&
          noOfComplaints.isEmpty &&
          corporalPunishmentReported.isEmpty;


  factory AscSectionGModel.fromEntity(AscSectionGEntity entity) {
    return AscSectionGModel()
      ..id = entity.id
      ..ascId = entity.ascId
      ..schoolAttackedDuringYear = entity.schoolAttackedDuringYear
      ..noOfAttacks = entity.noOfAttacks
      ..victimOfAttack = entity.victimOfAttack
      ..incidentRegisteredWithPolice = entity.incidentRegisteredWithPolice
      ..anyIncidenceOfCorporalPunishment = entity.anyIncidenceOfCorporalPunishment
      ..noOfComplaints = entity.noOfComplaints
      ..corporalPunishmentReported = entity.corporalPunishmentReported;
  }

  AscSectionGEntity toEntity() {
    return AscSectionGEntity(
      id: id,
      ascId: ascId,
      schoolAttackedDuringYear: schoolAttackedDuringYear,
      noOfAttacks: noOfAttacks,
      victimOfAttack: victimOfAttack,
      incidentRegisteredWithPolice: incidentRegisteredWithPolice,
      anyIncidenceOfCorporalPunishment: anyIncidenceOfCorporalPunishment,
      noOfComplaints: noOfComplaints,
      corporalPunishmentReported: corporalPunishmentReported,
    );
  }

  factory AscSectionGModel.fromJson(Map<String, dynamic> json) {
    return AscSectionGModel()
      ..id = json['id'] as int?
      ..ascId = json['ascId'] as int?
      ..schoolAttackedDuringYear = json['schoolAttackedDuringYear'] ?? ''
      ..noOfAttacks = json['noOfAttacks'] ?? ''
      ..victimOfAttack = json['victimOfAttack'] ?? ''
      ..incidentRegisteredWithPolice = json['incidentRegisteredWithPolice'] ?? ''
      ..anyIncidenceOfCorporalPunishment = json['anyIncidenceOfCorporalPunishment'] ?? ''
      ..noOfComplaints = json['noOfComplaints'] ?? ''
      ..corporalPunishmentReported = json['corporalPunishmentReported'] ?? '';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ascId': ascId,
      'schoolAttackedDuringYear': schoolAttackedDuringYear,
      'noOfAttacks': noOfAttacks,
      'victimOfAttack': victimOfAttack,
      'incidentRegisteredWithPolice': incidentRegisteredWithPolice,
      'anyIncidenceOfCorporalPunishment': anyIncidenceOfCorporalPunishment,
      'noOfComplaints': noOfComplaints,
      'corporalPunishmentReported': corporalPunishmentReported,
    };
  }

  @override
  String toString() {
    return 'AscSectionGModel{id: $id, ascId: $ascId, schoolAttackedDuringYear: $schoolAttackedDuringYear, noOfAttacks: $noOfAttacks, victimOfAttack: $victimOfAttack, incidentRegisteredWithPolice: $incidentRegisteredWithPolice, anyIncidenceOfCorporalPunishment: $anyIncidenceOfCorporalPunishment, noOfComplaints: $noOfComplaints, corporalPunishmentReported: $corporalPunishmentReported}';
  }
}
