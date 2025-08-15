
class SchoolModel {
  String? name;
  String? owner;
  String? creation;
  String? modified;
  String? modifiedBy;
  int? idx;
  int? docstatus;
  int? enabled;
  String? status;
  String? semisCode;
  String? clusterCode;
  String? schoolPrefix;
  String? schoolPostfix;
  String? schoolName;
  String? address;
  String? gpsCoordinateslatitude;
  String? gpsCoordinateslongitude;
  String? division;
  String? district;
  String? town;
  String? taluka;
  String? unionCouncil;
  String? newUcMcTc;
  String? schoolAdministration;
  String? gender;
  String? schoolMedium;
  String? level;
  String? location;
  String? shift;
  String? semisAlloted;
  String? ddoCostCenter;
  int? enrollment;
  int? teachers;
  int? classrRoms;
  int? totalRooms;
  int? restore;
  String? campusSchool;
  int? demerge;
  String? smcYear;
  String? schoolUser;
  String? ascCriteria;
  String? smcCriteria;
  String? gspCriteria;
  int? flood;
  int? damagedSchool;
  int? censusCreated;
  String? mergingSchool;
  String? doctype;
  List<YearlyCriteriaHistory>? yearlyCriteriaHistory;
  List<AdditionalNotifications>? additionalNotifications;

  SchoolModel(
      {this.name,
        this.owner,
        this.creation,
        this.modified,
        this.modifiedBy,
        this.idx,
        this.docstatus,
        this.enabled,
        this.status,
        this.semisCode,
        this.clusterCode,
        this.schoolPrefix,
        this.schoolPostfix,
        this.schoolName,
        this.address,
        this.gpsCoordinateslatitude,
        this.gpsCoordinateslongitude,
        this.division,
        this.district,
        this.town,
        this.taluka,
        this.unionCouncil,
        this.newUcMcTc,
        this.schoolAdministration,
        this.gender,
        this.schoolMedium,
        this.level,
        this.location,
        this.shift,
        this.semisAlloted,
        this.ddoCostCenter,
        this.enrollment,
        this.teachers,
        this.classrRoms,
        this.totalRooms,
        this.restore,
        this.campusSchool,
        this.demerge,
        this.smcYear,
        this.schoolUser,
        this.ascCriteria,
        this.smcCriteria,
        this.gspCriteria,
        this.flood,
        this.damagedSchool,
        this.censusCreated,
        this.mergingSchool,
        this.doctype,
        this.yearlyCriteriaHistory,
        this.additionalNotifications});

  SchoolModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    creation = json['creation'];
    modified = json['modified'];
    modifiedBy = json['modified_by'];
    idx = json['idx'];
    docstatus = json['docstatus'];
    enabled = json['enabled'];
    status = json['status'];
    semisCode = json['semis_code'];
    clusterCode = json['cluster_code'];
    schoolPrefix = json['school_prefix'];
    schoolPostfix = json['school_postfix'];
    schoolName = json['school_name'];
    address = json['address'];
    gpsCoordinateslatitude = json['gps_coordinateslatitude'];
    gpsCoordinateslongitude = json['gps_coordinateslongitude'];
    division = json['division'];
    district = json['district'];
    town = json['town'];
    taluka = json['taluka'];
    unionCouncil = json['union_council'];
    newUcMcTc = json['new_uc_mc_tc'];
    schoolAdministration = json['school_administration'];
    gender = json['gender'];
    schoolMedium = json['school_medium'];
    level = json['level'];
    location = json['location'];
    shift = json['shift'];
    semisAlloted = json['semis_alloted'];
    ddoCostCenter = json['ddo_cost_center'];
    enrollment = json['enrollment'];
    teachers = json['teachers'];
    classrRoms = json['classr_roms'];
    totalRooms = json['total_rooms'];
    restore = json['restore'];
    campusSchool = json['campus_school'];
    demerge = json['demerge'];
    smcYear = json['smc_year'];
    schoolUser = json['school_user'];
    ascCriteria = json['asc_criteria'];
    smcCriteria = json['smc_criteria'];
    gspCriteria = json['gsp_criteria'];
    flood = json['flood'];
    damagedSchool = json['damaged_school'];
    censusCreated = json['census_created'];
    mergingSchool = json['merging_school'];
    doctype = json['doctype'];
    if (json['yearly_criteria_history'] != null) {
      yearlyCriteriaHistory = <YearlyCriteriaHistory>[];
      json['yearly_criteria_history'].forEach((v) {
        yearlyCriteriaHistory!.add(new YearlyCriteriaHistory.fromJson(v));
      });
    }
    if (json['additional_notifications'] != null) {
      additionalNotifications = <AdditionalNotifications>[];
      json['additional_notifications'].forEach((v) {
        additionalNotifications!.add(new AdditionalNotifications.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['owner'] = this.owner;
    data['creation'] = this.creation;
    data['modified'] = this.modified;
    data['modified_by'] = this.modifiedBy;
    data['idx'] = this.idx;
    data['docstatus'] = this.docstatus;
    data['enabled'] = this.enabled;
    data['status'] = this.status;
    data['semis_code'] = this.semisCode;
    data['cluster_code'] = this.clusterCode;
    data['school_prefix'] = this.schoolPrefix;
    data['school_postfix'] = this.schoolPostfix;
    data['school_name'] = this.schoolName;
    data['address'] = this.address;
    data['gps_coordinateslatitude'] = this.gpsCoordinateslatitude;
    data['gps_coordinateslongitude'] = this.gpsCoordinateslongitude;
    data['division'] = this.division;
    data['district'] = this.district;
    data['town'] = this.town;
    data['taluka'] = this.taluka;
    data['union_council'] = this.unionCouncil;
    data['new_uc_mc_tc'] = this.newUcMcTc;
    data['school_administration'] = this.schoolAdministration;
    data['gender'] = this.gender;
    data['school_medium'] = this.schoolMedium;
    data['level'] = this.level;
    data['location'] = this.location;
    data['shift'] = this.shift;
    data['semis_alloted'] = this.semisAlloted;
    data['ddo_cost_center'] = this.ddoCostCenter;
    data['enrollment'] = this.enrollment;
    data['teachers'] = this.teachers;
    data['classr_roms'] = this.classrRoms;
    data['total_rooms'] = this.totalRooms;
    data['restore'] = this.restore;
    data['campus_school'] = this.campusSchool;
    data['demerge'] = this.demerge;
    data['smc_year'] = this.smcYear;
    data['school_user'] = this.schoolUser;
    data['asc_criteria'] = this.ascCriteria;
    data['smc_criteria'] = this.smcCriteria;
    data['gsp_criteria'] = this.gspCriteria;
    data['flood'] = this.flood;
    data['damaged_school'] = this.damagedSchool;
    data['census_created'] = this.censusCreated;
    data['merging_school'] = this.mergingSchool;
    data['doctype'] = this.doctype;
    if (this.yearlyCriteriaHistory != null) {
      data['yearly_criteria_history'] =
          this.yearlyCriteriaHistory!.map((v) => v.toJson()).toList();
    }
    if (this.additionalNotifications != null) {
      data['additional_notifications'] =
          this.additionalNotifications!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class YearlyCriteriaHistory {
  String? name;
  String? owner;
  String? creation;
  String? modified;
  String? modifiedBy;
  String? parent;
  String? parentfield;
  String? parenttype;
  int? idx;
  int? docstatus;
  String? year;
  String? ascCriteria;
  String? smcCriteria;
  String? gspCriteria;
  String? doctype;

  YearlyCriteriaHistory(
      {this.name,
        this.owner,
        this.creation,
        this.modified,
        this.modifiedBy,
        this.parent,
        this.parentfield,
        this.parenttype,
        this.idx,
        this.docstatus,
        this.year,
        this.ascCriteria,
        this.smcCriteria,
        this.gspCriteria,
        this.doctype});

  YearlyCriteriaHistory.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    creation = json['creation'];
    modified = json['modified'];
    modifiedBy = json['modified_by'];
    parent = json['parent'];
    parentfield = json['parentfield'];
    parenttype = json['parenttype'];
    idx = json['idx'];
    docstatus = json['docstatus'];
    year = json['year'];
    ascCriteria = json['asc_criteria'];
    smcCriteria = json['smc_criteria'];
    gspCriteria = json['gsp_criteria'];
    doctype = json['doctype'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['owner'] = this.owner;
    data['creation'] = this.creation;
    data['modified'] = this.modified;
    data['modified_by'] = this.modifiedBy;
    data['parent'] = this.parent;
    data['parentfield'] = this.parentfield;
    data['parenttype'] = this.parenttype;
    data['idx'] = this.idx;
    data['docstatus'] = this.docstatus;
    data['year'] = this.year;
    data['asc_criteria'] = this.ascCriteria;
    data['smc_criteria'] = this.smcCriteria;
    data['gsp_criteria'] = this.gspCriteria;
    data['doctype'] = this.doctype;
    return data;
  }
}

class AdditionalNotifications {
  String? name;
  String? owner;
  String? creation;
  String? modified;
  String? modifiedBy;
  String? parent;
  String? parentfield;
  String? parenttype;
  int? idx;
  int? docstatus;
  String? title;
  String? date;
  String? notification;
  String? doctype;

  AdditionalNotifications(
      {this.name,
        this.owner,
        this.creation,
        this.modified,
        this.modifiedBy,
        this.parent,
        this.parentfield,
        this.parenttype,
        this.idx,
        this.docstatus,
        this.title,
        this.date,
        this.notification,
        this.doctype});

  AdditionalNotifications.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    owner = json['owner'];
    creation = json['creation'];
    modified = json['modified'];
    modifiedBy = json['modified_by'];
    parent = json['parent'];
    parentfield = json['parentfield'];
    parenttype = json['parenttype'];
    idx = json['idx'];
    docstatus = json['docstatus'];
    title = json['title'];
    date = json['date'];
    notification = json['notification'];
    doctype = json['doctype'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['owner'] = this.owner;
    data['creation'] = this.creation;
    data['modified'] = this.modified;
    data['modified_by'] = this.modifiedBy;
    data['parent'] = this.parent;
    data['parentfield'] = this.parentfield;
    data['parenttype'] = this.parenttype;
    data['idx'] = this.idx;
    data['docstatus'] = this.docstatus;
    data['title'] = this.title;
    data['date'] = this.date;
    data['notification'] = this.notification;
    data['doctype'] = this.doctype;
    return data;
  }
}