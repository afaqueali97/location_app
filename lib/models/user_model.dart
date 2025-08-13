import 'dart:convert';

import 'package:rsu_mobile/utils/log.dart';

import 'base_model.dart';

class UserModel extends BaseModel{
  String id = '';
  String name = "";
  String email = "";
  String cnic = "";
  String enumeratorCode = "";
  String supervisorName = "";
  String supervisorCode = "";
  bool status = false;
  String mobile = "";
  String role = "";
  String password = "";
  List<dynamic> permissions = [];
  bool isRemembered = false;
  String address = "";

  UserModel({
    this.id = '',
    this.name = '',
    this.enumeratorCode = '',
    this.supervisorName = '',
    this.supervisorCode = '',
    this.email = '',
    this.mobile = '',
    this.role = '',
    this.password = '',
    this.address = '',
    this.permissions = const [],
  });

  UserModel.fromJson(Map<String,dynamic> json){
    id = "${json['id']??''}";
    name = json["user_name"]??"";
    email = json["user_email"]??"";
    cnic = json["user_cnic"]??"";
    mobile = json["user_phone_number"]??"";
    role = json["user_role_name"] ?? "";
    status = '${json["user_status"]}' == '1';


    List permission = json["user_permissions"] ?? [];
    permissions = permission.map((e)=>e.toString()).toList();
    Log.debug('$permission', tag: 'PERMISSION');
    Log.debug('$permissions', tag: 'PERMISSIONS');

    enumeratorCode = json["enumerator_code"] ?? "103";
    supervisorName = json["supervisor_name"] ?? "Hashim";
    supervisorCode = json["supervisor_code"] ?? "528";
    isRemembered = json['is_remembered'] ?? false;
  }



  Map<String, dynamic> toJsonForOffline() {
    return {
      "id" : id,
      "name" : name,
      "enumerator_code" : enumeratorCode,
      "supervisor_name" : supervisorName,
      "supervisor_code" : supervisorCode,
      "email" : email,
      "mobile" : mobile,
      "user_role_name" : role,
      "address" : address,
      "is_remembered": isRemembered,
      "permissions": jsonEncode(permissions),
    };
  }

  Map<String, String> toJson() {
    return {
      "email" : email,
      "password" : password,
    };
  }

  bool get isEmpty {
    return id.isEmpty;
  }

  //Roles
  bool get isEnumerator => role == "Enumerator" || role == "Supervisor" ;


  //========================( Household Permissions )=====================//
  bool get hasPlanningPermission => hasCreateHouseholdPermission || hasCreateWashPermission;
  bool get hasImplementationPermission => permissions.contains('Implementation');
  bool get hasMonitoringPermission => permissions.contains('Monitoring');

  //========================( Household Permissions )=====================//
  bool get hasCreateHouseholdPermission => permissions.contains('household-information-create');
  bool get hasViewHouseholdPermission => permissions.contains('household-information-view');
  bool get hasHouseholdListPermission => permissions.contains('household-listing-fetch');

  //========================( Wash Permissions )=====================//
  bool get hasCreateWashPermission => hasCreateWashSanitationPermission || hasCreateWashWaterPermission;

  bool get hasCreateWashSanitationPermission => permissions.contains('wash-sanitation-create');
  bool get hasViewWashSanitationPermission => permissions.contains('wash-sanitation-view');
  bool get hasWashSanitationListPermission => permissions.contains('wash-sanitation-listing-fetch');

  bool get hasCreateWashWaterPermission => permissions.contains('wash-water-create');
  bool get hasViewWashWaterPermission => permissions.contains('wash-water-view');
  bool get hasWashWaterListPermission => permissions.contains('wash-water-listing-fetch');

  @override
  String toString() {
    return 'UserModel{id: $id, name: $name, enumeratorCode: $enumeratorCode, supervisorName: $supervisorName, supervisorCode: $supervisorCode, email: $email, status: $status, mobile: $mobile, role: $role, password: $password, permissions: $permissions, isRemembered: $isRemembered, address: $address}';
  }

// @override
  // String toString() {
  //   return name;
  // }

}
