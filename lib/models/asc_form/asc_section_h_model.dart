import '../../local_db/entities/school/asc_section_h_entity.dart';

class SectionHModel {
  /// SECTION H – TEACHING AND NON-TEACHING INFORMATION

  int? id;
  int? ascId;

  // teaching staff fields
  String governmentMaleTeachers = '';
  String governmentFemaleTeachers = '';
  String nonGovernmentMaleTeachers = '';
  String nonGovernmentFemaleTeachers = '';
  String totalTeachers = '';

  // non-teaching staff fields
  String nonTeachingMaleStaff = '';
  String nonTeachingFemaleStaff = '';
  String totalNonTeachingStaff = '';

  SectionHModel();

  bool get isEmpty =>
      governmentMaleTeachers.isEmpty &&
          governmentFemaleTeachers.isEmpty &&
          nonGovernmentMaleTeachers.isEmpty &&
          nonGovernmentFemaleTeachers.isEmpty &&
          totalTeachers.isEmpty &&
          nonTeachingMaleStaff.isEmpty &&
          nonTeachingFemaleStaff.isEmpty &&
          totalNonTeachingStaff.isEmpty;


  factory SectionHModel.fromEntity(SectionHEntity entity) {
    return SectionHModel()
      ..id = entity.id
      ..ascId = entity.ascId
      ..governmentMaleTeachers = entity.governmentMaleTeachers
      ..governmentFemaleTeachers = entity.governmentFemaleTeachers
      ..nonGovernmentMaleTeachers = entity.nonGovernmentMaleTeachers
      ..nonGovernmentFemaleTeachers = entity.nonGovernmentFemaleTeachers
      ..totalTeachers = entity.totalTeachers
      ..nonTeachingMaleStaff = entity.nonTeachingMaleStaff
      ..nonTeachingFemaleStaff = entity.nonTeachingFemaleStaff
      ..totalNonTeachingStaff = entity.totalNonTeachingStaff;
  }

  SectionHEntity toEntity() {
    return SectionHEntity(
      id: id,
      ascId: ascId,
      governmentMaleTeachers: governmentMaleTeachers,
      governmentFemaleTeachers: governmentFemaleTeachers,
      nonGovernmentMaleTeachers: nonGovernmentMaleTeachers,
      nonGovernmentFemaleTeachers: nonGovernmentFemaleTeachers,
      totalTeachers: totalTeachers,
      nonTeachingMaleStaff: nonTeachingMaleStaff,
      nonTeachingFemaleStaff: nonTeachingFemaleStaff,
      totalNonTeachingStaff: totalNonTeachingStaff,
    );
  }

  factory SectionHModel.fromJson(Map<String, dynamic> json) {
    return SectionHModel()
      ..id = json['id'] as int?
      ..ascId = json['ascId'] as int?
      ..governmentMaleTeachers = json['governmentMaleTeachers'] ?? ''
      ..governmentFemaleTeachers = json['governmentFemaleTeachers'] ?? ''
      ..nonGovernmentMaleTeachers = json['nonGovernmentMaleTeachers'] ?? ''
      ..nonGovernmentFemaleTeachers = json['nonGovernmentFemaleTeachers'] ?? ''
      ..totalTeachers = json['totalTeachers'] ?? ''
      ..nonTeachingMaleStaff = json['nonTeachingMaleStaff'] ?? ''
      ..nonTeachingFemaleStaff = json['nonTeachingFemaleStaff'] ?? ''
      ..totalNonTeachingStaff = json['totalNonTeachingStaff'] ?? '';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ascId': ascId,
      'governmentMaleTeachers': governmentMaleTeachers,
      'governmentFemaleTeachers': governmentFemaleTeachers,
      'nonGovernmentMaleTeachers': nonGovernmentMaleTeachers,
      'nonGovernmentFemaleTeachers': nonGovernmentFemaleTeachers,
      'totalTeachers': totalTeachers,
      'nonTeachingMaleStaff': nonTeachingMaleStaff,
      'nonTeachingFemaleStaff': nonTeachingFemaleStaff,
      'totalNonTeachingStaff': totalNonTeachingStaff,
    };
  }

  @override
  String toString() {
    return 'SectionHModel{id: $id, ascId: $ascId,}';
  }
}
