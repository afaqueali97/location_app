import '../../local_db/entities/school/asc_section_f_entity.dart';

class AscSectionFModel{
  int? id;
  int? ascId;
  String costCenter = '';
  String isSMCReceived = '';
  String totalSMCFundPrice = '';
  String infrastructurePrice = '';
  String learningMTPrice = '';
  String cleanEnvironment = '';
  String totalUtilized = '';


  AscSectionFModel();

  AscSectionFModel.named({
    this.id,
    this.ascId,
    this.costCenter = '',
    this.isSMCReceived = '',
    this.totalSMCFundPrice = '',
    this.infrastructurePrice = '',
    this.learningMTPrice = '',
    this.cleanEnvironment = '',
    this.totalUtilized = '',
  });

  bool get isEmpty =>
      costCenter.isEmpty &&
      isSMCReceived.isEmpty &&
      totalSMCFundPrice.isEmpty &&
      infrastructurePrice.isEmpty &&
      learningMTPrice.isEmpty &&
      cleanEnvironment.isEmpty &&
      totalUtilized.isEmpty;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'asc_id': ascId,
      'cost_center': costCenter,
      'is_smc_received': isSMCReceived,
      'total_smc_fund_price': totalSMCFundPrice,
      'infrastructure_price': infrastructurePrice,
      'learning_mt_price': learningMTPrice,
      'clean_environment': cleanEnvironment,
      'total_utilized': totalUtilized,
    };
  }

  factory AscSectionFModel.fromJson(Map<String, dynamic> json) {
    return AscSectionFModel.named(
      id: json['id'],
      ascId: json['asc_id'],
      costCenter: json['cost_center'] ?? '',
      isSMCReceived: json['is_smc_received'] ?? '',
      totalSMCFundPrice: json['total_smc_fund_price'] ?? '',
      infrastructurePrice: json['infrastructure_price'] ?? '',
      learningMTPrice: json['learning_mt_price'] ?? '',
      cleanEnvironment: json['clean_environment'] ?? '',
      totalUtilized: json['total_utilized'] ?? '',
    );
  }

  factory AscSectionFModel.fromEntity(AscSectionFEntity entity) {
    return AscSectionFModel.named(
      id: entity.id,
      ascId: entity.ascId,
      costCenter: entity.costCenter,
      isSMCReceived: entity.isSMCReceived,
      totalSMCFundPrice: entity.totalSMCFundPrice,
      infrastructurePrice: entity.infrastructurePrice,
      learningMTPrice: entity.learningMTPrice,
      cleanEnvironment: entity.cleanEnvironment,
      totalUtilized: entity.totalUtilized,
    );
  }

  AscSectionFEntity toEntity() {
    return AscSectionFEntity(
      id: id,
      ascId: ascId,
      costCenter: costCenter,
      isSMCReceived: isSMCReceived,
      totalSMCFundPrice: totalSMCFundPrice,
      infrastructurePrice: infrastructurePrice,
      learningMTPrice: learningMTPrice,
      cleanEnvironment: cleanEnvironment,
      totalUtilized: totalUtilized,
    );
  }
}