import 'package:rsu_mobile/models/image_model.dart';
import '../../local_db/entities/school/asc_section_i_entity.dart';
/// Created By: Bilawal Mehmood Created on 16-Aug-2025
class AscSectionIModel{
  int? id;
  int? ascId;
  String name = '';
  String cnic = '';
  String phone = '';
  String email = '';
  String gender = '';
  String designation = '';
  String designationOtherSpecify = '';
  String date = '';
  List<ImageModel> ascImage = [];
  String dataEnumerator = '';
  String dataEnumName = '';
  String dataEnumCnic = '';
  String dataEnumPhone = '';
  String remarks = '';



  AscSectionIModel();

  AscSectionIModel.nammed({
    this.id,
    this.ascId,
    this.name = '',
    this.cnic = '',
    this.phone = '',
    this.email = '',
    this.gender = '',
    this.designation = '',
    this.designationOtherSpecify = '',
    this.date = '',
    this.dataEnumerator = '',
    this.dataEnumName = '',
    this.dataEnumCnic = '',
    this.dataEnumPhone = '',
    this.remarks = '',

  });

  bool get isEmpty =>
      name.isEmpty &&
      cnic.isEmpty &&
      phone.isEmpty ;


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'asc_id': ascId,
      'name': name,
      'cnic': cnic,
      'phone': phone,
      'email': email,
      'gender': gender,
      'designation': designation,
      'designation_other_specify': designationOtherSpecify,
      'date': date,
      'dataEnumerator': dataEnumerator,
      'dataEnumName': dataEnumName,
      'dataEnumCnic': dataEnumCnic,
      'dataEnumPhone': dataEnumPhone,
      'remarks': remarks,

    };
  }

  factory AscSectionIModel.fromJson(Map<String, dynamic> json) {
    return AscSectionIModel.nammed(
      id: json['id'],
      ascId: json['asc_id'],
      name: json['name'] ?? '',
      cnic: json['cnic'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      gender: json['gender'] ?? '',
      designation: json['designation'] ?? '',
      designationOtherSpecify: json['designation_other_specify'] ?? '',
      date: json['date'] ?? '',
      dataEnumerator: json['dataEnumerator'] ?? '',
      dataEnumName: json['dataEnumName'] ?? '',
      dataEnumCnic: json['dataEnumCnic'] ?? '',
      dataEnumPhone: json['dataEnumPhone'] ?? '',
      remarks: json['remarks'] ?? '',

    );
  }

  factory AscSectionIModel.fromEntity(AscSectionIEntity entity) {
    return AscSectionIModel.nammed(
      id: entity.id,
      ascId: entity.ascId,
      name: entity.name,
      cnic: entity.cnic,
      phone: entity.phone,
      email: entity.email,
      gender: entity.gender,
      designation: entity.designation,
      designationOtherSpecify: entity.designationOtherSpecify,
      date: entity.date,
      dataEnumerator: entity.dataEnumerator,
      dataEnumName: entity.dataEnumName,
      dataEnumCnic: entity.dataEnumCnic,
      dataEnumPhone: entity.dataEnumPhone,
      remarks: entity.remarks,

    );
  }

  AscSectionIEntity toEntity() {
    return AscSectionIEntity(
      ascId: ascId,
      name: name,
      cnic: cnic,
      phone: phone,
      email: email,
      gender: gender,
      designation: designation,
      designationOtherSpecify: designationOtherSpecify,
      date: date,
      dataEnumerator: dataEnumerator,
      dataEnumName: dataEnumName,
      dataEnumCnic: dataEnumCnic,
      dataEnumPhone: dataEnumPhone,
      remarks: remarks,
    );
  }
}