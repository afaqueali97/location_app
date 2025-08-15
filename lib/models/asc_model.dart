import 'package:rsu_mobile/local_db/entities/school/asc_entity.dart';
import 'package:rsu_mobile/local_db/entities/school/gi_entity.dart';

class ASCModel {
  int? id;
  bool isSynced = false;
  int currentSectionId = 0;
  GIModel generalInfo = GIModel();

  ASCModel({this.id});

  //TODO: Add more fields as per requirements
  set saveASCIdToAllNestedModels(int ascId) {
    id = ascId;
    generalInfo.ascId = ascId;
  }


  Map<String, dynamic> toJson() => {'current_section_id': currentSectionId, 'id': id, 'gi': generalInfo.toJson()};

  ASCModel.fromJson(Map<String, dynamic> json)
    : id = json['id'],
      currentSectionId = json['current_section_id'] ?? 0,
        generalInfo = GIModel.fromJson(json['gi'] ?? {});

  factory ASCModel.fromEntity(ASCEntity entity) {
    return ASCModel(id: entity.id)..currentSectionId = entity.currentSectionId;
  }

  ASCEntity toEntity() {
    return ASCEntity(id, currentSectionId);
  }
}

class GIModel {
  int? id; // for database primary key
  int? ascId;
  String visitDate = '';
  String year = '';
  String coordinates = '';
  String semisCode = '';
  String clusterCode = '';
  String schoolNamePrefix = '';
  String yearOfEstablishment = '';
  String phone = '';
  String presentAddress = '';
  String district = '';
  String taluka = '';
  String uc = '';
  String region = '';
  String village = '';
  String deh = '';
  String tappa = '';
  String nationalAssembly = '';
  String provincialAssembly = '';
  String visibleLocation = '';
  String location = '';
  String schoolLocation = '';
  String level = '';
  String gender = '';
  String shift = '';
  String schoolAdministration = '';
  String schoolDetail = '';
  String isBranchSchool = '';
  String isCampusSchool = '';
  String isAdoptedSchool = '';
  String isClusterHubSchool = '';
  List<String> adjacentSchools = [];
  String noOfSEFSchool = '';
  String noOfPrivateSchool = '';

  GIModel();

  GIModel.nammed({
    this.id,
    this.ascId,
    this.visitDate = '',
    this.year = '',
    this.coordinates = '',
    this.semisCode = '',
    this.clusterCode = '',
    this.schoolNamePrefix = '',
    this.yearOfEstablishment = '',
    this.phone = '',
    this.presentAddress = '',
    this.district = '',
    this.taluka = '',
    this.uc = '',
    this.region = '',
    this.village = '',
    this.deh = '',
    this.tappa = '',
    this.nationalAssembly = '',
    this.provincialAssembly = '',
    this.visibleLocation = '',
    this.location = '',
    this.schoolLocation = '',
    this.level = '',
    this.gender = '',
    this.shift = '',
    this.schoolAdministration = '',
    this.schoolDetail = '',
    this.isBranchSchool = '',
    this.isCampusSchool = '',
    this.isAdoptedSchool = '',
    this.isClusterHubSchool = '',
    this.adjacentSchools = const [],
    this.noOfSEFSchool = '',
    this.noOfPrivateSchool = '',
  });

  bool get isEmpty =>
      visitDate.isEmpty &&
      year.isEmpty &&
      coordinates.isEmpty &&
      semisCode.isEmpty &&
      clusterCode.isEmpty &&
      schoolNamePrefix.isEmpty &&
      yearOfEstablishment.isEmpty &&
      phone.isEmpty &&
      presentAddress.isEmpty &&
      district.isEmpty &&
      // taluka.isEmpty &&
      // uc.isEmpty &&
      region.isEmpty &&
      village.isEmpty &&
      deh.isEmpty &&
      tappa.isEmpty &&
      nationalAssembly.isEmpty &&
      provincialAssembly.isEmpty &&
      visibleLocation.isEmpty &&
      location.isEmpty &&
      schoolLocation.isEmpty &&
      level.isEmpty &&
      gender.isEmpty &&
      shift.isEmpty &&
      schoolAdministration.isEmpty &&
      schoolDetail.isEmpty &&
      isBranchSchool.isEmpty &&
      isCampusSchool.isEmpty &&
      isAdoptedSchool.isEmpty &&
      isClusterHubSchool.isEmpty &&
      adjacentSchools.isEmpty &&
      noOfSEFSchool.isEmpty &&
      noOfPrivateSchool.isEmpty;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'asc_id': ascId,
      'visit_date': visitDate,
      'year': year,
      'coordinates': coordinates,
      'semis_code': semisCode,
      'cluster_code': clusterCode,
      'school_name_prefix': schoolNamePrefix,
      'year_of_establishment': yearOfEstablishment,
      'phone': phone,
      'present_address': presentAddress,
      'district': district,
      'taluka': taluka,
      'uc': uc,
      'region': region,
      'village': village,
      'deh': deh,
      'tappa': tappa,
      'national_assembly': nationalAssembly,
      'provincial_assembly': provincialAssembly,
      'visible_location': visibleLocation,
      'location': location,
      'school_location': schoolLocation,
      'level': level,
      'gender': gender,
      'shift': shift,
      'school_administration': schoolAdministration,
      'school_detail': schoolDetail,
      'is_branch_school': isBranchSchool,
      'is_campus_school': isCampusSchool,
      'is_adopted_school': isAdoptedSchool,
      'is_cluster_hub_school': isClusterHubSchool,
      'adjacent_schools': adjacentSchools,
      'no_of_sef_school': noOfSEFSchool,
      'no_of_private_school': noOfPrivateSchool,
    };
  }

  factory GIModel.fromJson(Map<String, dynamic> json) {
    return GIModel.nammed(
      id: json['id'],
      ascId: json['asc_id'],
      visitDate: json['visit_date'] ?? '',
      year: json['year'] ?? '',
      coordinates: json['coordinates'] ?? '',
      semisCode: json['semis_code'] ?? '',
      clusterCode: json['cluster_code'] ?? '',
      schoolNamePrefix: json['school_name_prefix'] ?? '',
      yearOfEstablishment: json['year_of_establishment'] ?? '',
      phone: json['phone'] ?? '',
      presentAddress: json['present_address'] ?? '',
      district: json['district'] ?? '',
      taluka: json['taluka'] ?? '',
      uc: json['uc'] ?? '',
      region: json['region'] ?? '',
      village: json['village'] ?? '',
      deh: json['deh'] ?? '',
      tappa: json['tappa'] ?? '',
      nationalAssembly: json['national_assembly'] ?? '',
      provincialAssembly: json['provincial_assembly'] ?? '',
      visibleLocation: json['visible_location'] ?? '',
      location: json['location'] ?? '',
      schoolLocation: json['school_location'] ?? '',
      level: json['level'] ?? '',
      gender: json['gender'] ?? '',
      shift: json['shift'] ?? '',
      schoolAdministration: json['school_administration'] ?? '',
      schoolDetail: json['school_detail'] ?? '',
      isBranchSchool: json['is_branch_school'] ?? '',
      isCampusSchool: json['is_campus_school'] ?? '',
      isAdoptedSchool: json['is_adopted_school'] ?? '',
      isClusterHubSchool: json['is_cluster_hub_school'] ?? '',
      adjacentSchools: List<String>.from(json['adjacent_schools'] ?? []),
      noOfSEFSchool: json['no_of_sef_school'] ?? '',
      noOfPrivateSchool: json['no_of_private_school'] ?? '',
    );
  }

  GIEntity toEntity() {
    return GIEntity(
      id: id,
      ascId: ascId,
      visitDate: visitDate,
      year: year,
      coordinates: coordinates,
      semisCode: semisCode,
      clusterCode: clusterCode,
      schoolNamePrefix: schoolNamePrefix,
      yearOfEstablishment: yearOfEstablishment,
      phone: phone,
      presentAddress: presentAddress,
      district: district,
      taluka: taluka,
      uc: uc,
      region: region,
      village: village,
      deh: deh,
      tappa: tappa,
      nationalAssembly: nationalAssembly,
      provincialAssembly: provincialAssembly,
      visibleLocation: visibleLocation,
      location: location,
      schoolLocation: schoolLocation,
      level: level,
      gender: gender,
      shift: shift,
      schoolAdministration: schoolAdministration,
      schoolDetail: schoolDetail,
      isBranchSchool: isBranchSchool,
      isCampusSchool: isCampusSchool,
      isAdoptedSchool: isAdoptedSchool,
      isClusterHubSchool: isClusterHubSchool,
      adjacentSchools: adjacentSchools.join(','),
      noOfSEFSchool: noOfSEFSchool,
      noOfPrivateSchool: noOfPrivateSchool,
    );
  }

  factory GIModel.fromEntity(GIEntity entity){
    return GIModel.nammed(
        id: entity.id,
        ascId: entity.ascId,
        visitDate: entity.visitDate,
        year: entity.year,
        coordinates: entity.coordinates,
        semisCode: entity.semisCode,
        clusterCode: entity.clusterCode,
        schoolNamePrefix: entity.schoolNamePrefix,
        yearOfEstablishment: entity.yearOfEstablishment,
        phone: entity.phone,
        presentAddress: entity.presentAddress,
        district: entity.district,
        taluka: entity.taluka,
        uc: entity.uc,
        region: entity.region,
        village: entity.village,
        deh: entity.deh,
        tappa: entity.tappa,
        nationalAssembly: entity.nationalAssembly,
        provincialAssembly: entity.provincialAssembly,
        visibleLocation: entity.visibleLocation,
        location: entity.location,
        schoolLocation: entity.schoolLocation,
        level: entity.level,
        gender: entity.gender,
        shift: entity.shift,
        schoolAdministration: entity.schoolAdministration,
        schoolDetail: entity.schoolDetail,
        isBranchSchool: entity.isBranchSchool,
        isCampusSchool: entity.isCampusSchool,
        isAdoptedSchool: entity.isAdoptedSchool,
        isClusterHubSchool: entity.isClusterHubSchool,
        adjacentSchools: entity.adjacentSchools.split(',').where((e) => e.isNotEmpty).toList(),
        noOfSEFSchool: entity.noOfSEFSchool,
        noOfPrivateSchool: entity.noOfPrivateSchool,
    );
  }
}
