
class SchoolModel {
  String name = "";
  String owner = "";
  String status = "";
  String semisCode = "";
  String clusterCode = "";
  String schoolPrefix = "";
  String schoolPostfix = "";
  String schoolName = "";
  String address = "";
  String gpsCoordinatesLatitude = "";
  String gpsCoordinatesLongitude = "";
  String division = "";
  String district = "";
  String town = "";
  String taluka = "";
  String unionCouncil = "";
  String newUcMcTc = "";
  String schoolAdministration = "";
  String gender = "";
  String schoolMedium = "";
  String level = "";
  String location = "";
  String shift = "";

  SchoolModel({
    this.name = "",
    this.owner = "",
    this.status = "",
    this.semisCode = "",
    this.clusterCode = "",
    this.schoolPrefix = "",
    this.schoolPostfix = "",
    this.schoolName = "",
    this.address = "",
    this.gpsCoordinatesLatitude = "",
    this.gpsCoordinatesLongitude = "",
    this.division = "",
    this.district = "",
    this.town = "",
    this.taluka = "",
    this.unionCouncil = "",
    this.newUcMcTc = "",
    this.schoolAdministration = "",
    this.gender = "",
    this.schoolMedium = "",
    this.level = "",
    this.location = "",
    this.shift = "",
  });

  SchoolModel.fromJson(Map<String, dynamic> json) {
    name = json['name'] ?? "";
    owner = json['owner'] ?? "";
    status = json['status'] ?? "";
    semisCode = json['semis_code'] ?? "";
    clusterCode = json['cluster_code'] ?? "";
    schoolPrefix = json['school_prefix'] ?? "";
    schoolPostfix = json['school_postfix'] ?? "";
    schoolName = json['school_name'] ?? "";
    address = json['address'] ?? "";
    gpsCoordinatesLatitude = json['gps_coordinateslatitude'] ?? "";
    gpsCoordinatesLongitude = json['gps_coordinateslongitude'] ?? "";
    division = json['division'] ?? "";
    district = json['district'] ?? "";
    town = json['town'] ?? "";
    taluka = json['taluka'] ?? "";
    unionCouncil = json['union_council'] ?? "";
    newUcMcTc = json['new_uc_mc_tc'] ?? "";
    schoolAdministration = json['school_administration'] ?? "";
    gender = json['gender'] ?? "";
    schoolMedium = json['school_medium'] ?? "";
    level = json['level'] ?? "";
    location = json['location'] ?? "";
    shift = json['shift'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['owner'] = owner;
    data['status'] = status;
    data['semis_code'] = semisCode;
    data['cluster_code'] = clusterCode;
    data['school_prefix'] = schoolPrefix;
    data['school_postfix'] = schoolPostfix;
    data['school_name'] = schoolName;
    data['address'] = address;
    data['gps_coordinateslatitude'] = gpsCoordinatesLatitude;
    data['gps_coordinateslongitude'] = gpsCoordinatesLongitude;
    data['division'] = division;
    data['district'] = district;
    data['town'] = town;
    data['taluka'] = taluka;
    data['union_council'] = unionCouncil;
    data['new_uc_mc_tc'] = newUcMcTc;
    data['school_administration'] = schoolAdministration;
    data['gender'] = gender;
    data['school_medium'] = schoolMedium;
    data['level'] = level;
    data['location'] = location;
    data['shift'] = shift;
    return data;
  }
}
