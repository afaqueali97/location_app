import 'dart:convert';

import 'package:rsu_mobile/models/asc_form/adjacent_school_model.dart';

import '../../local_db/entities/school/asc_section_a_entity.dart';

class AscSectionAModel {
  int? id; // for database primary key
  int? ascId;
  String visitDate = '';
  String year = '';
  String longitude = '';
  String latitude = '';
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
  String schoolDuration = '';
  String majorReason = '';
  String isBranchSchool = '';
  String semisMainCode = '';
  String isCampusSchool = '';
  String noOfMergeSchool = '';
  String isAdoptedSchool = '';
  String whoIsAdopted = '';
  String whoIsAdoptedOtherSpecify = '';
  String adoptedName = '';
  String adoptedPhone = '';
  String adoptedDate = '';
  String isClusterHubSchool = '';
  String noOfFeederSchool = '';
  String nameOfCHT = '';
  String chtGazzetedOfficer = '';
  List<AdjacentSchoolModel> adjacentSchools = [];
  String noOfSEFSchool = '';
  String noOfPrivateSchool = '';

  AscSectionAModel();

  AscSectionAModel.nammed({
    this.id,
    this.ascId,
    this.visitDate = '',
    this.year = '',
    this.longitude = '',
    this.latitude = '',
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
    this.schoolDuration = '',
    this.majorReason = '',
    this.semisMainCode = '',
    this.noOfMergeSchool = '',
    this.whoIsAdopted = '',
    this.whoIsAdoptedOtherSpecify = '',
    this.adoptedName = '',
    this.adoptedPhone = '',
    this.adoptedDate = '',
    this.nameOfCHT = '',
    this.chtGazzetedOfficer = '',
    this.noOfFeederSchool = '',
  });

  bool get isEmpty =>
      visitDate.isEmpty &&
          // year.isEmpty &&
          semisCode.isEmpty &&
          // clusterCode.isEmpty &&
          // schoolNamePrefix.isEmpty &&
          // yearOfEstablishment.isEmpty &&
          phone.isEmpty &&
          presentAddress.isEmpty &&
          // district.isEmpty &&
          // taluka.isEmpty &&
          // uc.isEmpty &&
          // region.isEmpty &&
          // village.isEmpty &&
          // deh.isEmpty &&
          // tappa.isEmpty &&
          // nationalAssembly.isEmpty &&
          // provincialAssembly.isEmpty &&
          visibleLocation.isEmpty &&
          location.isEmpty &&
          schoolLocation.isEmpty &&
          // level.isEmpty &&
          gender.isEmpty &&
          // shift.isEmpty &&
          schoolAdministration.isEmpty &&
          schoolDetail.isEmpty &&
          isBranchSchool.isEmpty &&
          isCampusSchool.isEmpty &&
          isAdoptedSchool.isEmpty &&
          isClusterHubSchool.isEmpty &&
          adjacentSchools.isEmpty ;
          // noOfSEFSchool.isEmpty &&
          // noOfPrivateSchool.isEmpty;


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'asc_id': ascId,
      'visit_date': visitDate,
      'year': year,
      'longitude': longitude,
      'latitude': latitude,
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
      'school_duration': schoolDuration,
      'major_reason': majorReason,
      'semis_main_code': semisMainCode,
      'no_of_merge_school': noOfMergeSchool,
      'who_is_adopted': whoIsAdopted,
      'who_is_adopted_other_specify': whoIsAdoptedOtherSpecify,
      'adopted_name': adoptedName,
      'adopted_phone': adoptedPhone,
      'adopted_date': adoptedDate,
      'name_of_cht': nameOfCHT,
      'cht_gazzeted_officer': chtGazzetedOfficer,
      'no_of_feeder_school': noOfFeederSchool,
    };
  }

  factory AscSectionAModel.fromJson(Map<String, dynamic> json) {
    return AscSectionAModel.nammed(
      id: json['id'],
      ascId: json['asc_id'],
      visitDate: json['visit_date'] ?? '',
      year: json['year'] ?? '',
      longitude: json['longitude'] ?? '',
      latitude: json['latitude'] ?? '',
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
      noOfSEFSchool: json['no_of_sef_school'] ?? '',
      noOfPrivateSchool: json['no_of_private_school'] ?? '',
      schoolDuration: json['school_duration'] ?? '',
      majorReason: json['major_reason'] ?? '',
      semisMainCode: json['semis_main_code'] ?? '',
      noOfMergeSchool: json['no_of_merge_school'] ?? '',
      whoIsAdopted: json['who_is_adopted'] ?? '',
      whoIsAdoptedOtherSpecify: json['who_is_adopted_other_specify'] ?? '',
      adoptedName: json['adopted_name'] ?? '',
      adoptedPhone: json['adopted_phone'] ?? '',
      adoptedDate: json['adopted_date'] ?? '',
      nameOfCHT: json['name_of_cht'] ?? '',
      chtGazzetedOfficer: json['cht_gazzeted_officer'] ?? '',
      noOfFeederSchool: json['no_of_feeder_school'] ?? '',
    );
  }

  AscSectionAEntity toEntity() {
    return AscSectionAEntity(
      id: id,
      ascId: ascId,
      visitDate: visitDate,
      year: year,
      longitude: longitude,
      latitude: latitude,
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
      adjacentSchools: jsonEncode(adjacentSchools.map((e) => e.toJson()).toList()),
      noOfSEFSchool: noOfSEFSchool,
      noOfPrivateSchool: noOfPrivateSchool,
      schoolDuration: schoolDuration,
      majorReason: majorReason,
      semisMainCode: semisMainCode,
      noOfMergeSchool: noOfMergeSchool,
      whoIsAdopted: whoIsAdopted,
      whoIsAdoptedOtherSpecify: whoIsAdoptedOtherSpecify,
      adoptedName: adoptedName,
      adoptedPhone: adoptedPhone,
      adoptedDate: adoptedDate,
      nameOfCHT: nameOfCHT,
      chtGazzetedOfficer: chtGazzetedOfficer,
      noOfFeederSchool: noOfFeederSchool,
    );
  }

  factory AscSectionAModel.fromEntity(AscSectionAEntity entity){
    return AscSectionAModel.nammed(
      id: entity.id,
      ascId: entity.ascId,
      visitDate: entity.visitDate,
      year: entity.year,
      latitude: entity.latitude,
      longitude: entity.longitude,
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
      adjacentSchools: (entity.adjacentSchools.isNotEmpty)
          ? (jsonDecode(entity.adjacentSchools) as List)
              .map((e) => AdjacentSchoolModel.fromJson(e))
              .toList()
          : [],
      noOfSEFSchool: entity.noOfSEFSchool,
      noOfPrivateSchool: entity.noOfPrivateSchool,
      schoolDuration: entity.schoolDuration,
      majorReason: entity.majorReason,
      semisMainCode: entity.semisMainCode,
      noOfMergeSchool: entity.noOfMergeSchool,
      whoIsAdopted: entity.whoIsAdopted,
      whoIsAdoptedOtherSpecify: entity.whoIsAdoptedOtherSpecify,
      adoptedName: entity.adoptedName,
      adoptedPhone: entity.adoptedPhone,
      adoptedDate: entity.adoptedDate,
      nameOfCHT: entity.nameOfCHT,
      chtGazzetedOfficer: entity.chtGazzetedOfficer,
      noOfFeederSchool: entity.noOfFeederSchool,

    );
  }
}
