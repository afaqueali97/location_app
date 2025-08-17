import 'package:floor/floor.dart';

import 'asc_entity.dart';

@Entity(
  tableName: 'SectionCEntity',
  foreignKeys: [
    ForeignKey(
      childColumns: ['asc_id'],
      parentColumns: ['id'],
      entity: ASCEntity,
      onDelete: ForeignKeyAction.cascade,
    )
  ],
  indices: [Index(value: ['asc_id'], unique: true)],
)
class AscSectionCEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  @ColumnInfo(name: 'asc_id')
  final int? ascId;

  // Basic Facilities
  final String electricityAvailable;
  final String reasonForNoElectricity;
  final String statusOfElectrification;
  final String electricitySource;
  final String meterDetails;
  final int noOfSolarPlates;
  final String boundaryWallAvailable;
  final String heightOfBoundaryWall;
  final String conditionOfBoundaryWall;
  final String waterAvailable;
  final String studentToiletFacility;
  final String staffToiletFacility;
  final String functionalToiletConditions;
  final String nonFunctionalToiletReasons;
  final String rampAvailable;
  final String handWashFacility;

  ///
  final String drinkingWaterSource;
  final String drinkingWaterProvisionMode;
  final String toiletLockSystemAvailable;
  final String specialNeedsToiletAvailable;
  final String studentsCanLockToilet;
  final String soapAvailableAtHandWash;

  final int functionalStudentToilets;
  final int nonFunctionalStudentToilets;
  final int functionalStaffToilets;
  final int nonFunctionalStaffToilets;

  final String firstAidItemsAvailable;
  final int libraryBooksCount;
  final String sportsEquipmentAvailable;
  final int treePlantationCount;
  final String internetConnectionType;
  final String internetSignalCoverage;
  final int playGroundArea;

  final String computerLabAvailable;
  final String computerLabAttendantAvailable;
  final String chemistryLabAvailable;
  final String chemistryLabAttendantAvailable;
  final String biologyLabAvailable;
  final String biologyLabAttendantAvailable;
  final String scienceLabAvailable;
  final String scienceLabAttendantAvailable;
  final String physicsLabAvailable;
  final String physicsLabAttendantAvailable;
  final String homeEconomicsLabAvailable;
  final String homeEconomicsLabAttendantAvailable;

  final String ictFacilityAvailable;
  final String digitalFacilityForOnlineTeaching;

  final String medicalFirstAidBox;
  final String playGround;
  final String library;
  final String sportsEquipment;
  final String treePlantation;
  final String internetConnection;
  final String mobileServiceAvailable;
  final String hostel;
  final String canteen;
  final String auditorium;
  final String noOfHostelRooms;
  final String canteenAdministratedBy;
  final String auditoriumScreenSoundSystem;

  // facility Working
  final int blackboardsWorking;
  final int whiteBoardsWorking;
  final int smartBoardWorking;
  final int noticeBoardWorking;
  final int studentChairsSingleDeskWorking;
  final int twoSeaterStudentDeskWorking;
  final int threeSeaterStudentDeskWorking;
  final int studentBenchesWorking;
  final int teacherChairsWorking;
  final int teacherTablesWorking;
  final int almirahsWorking;
  final int computersForLabWorking;
  final int computersForOfficeWorking;
  final int tabletSmartPhoneWorking;
  final int laptopChromebookWorking;
  final int fireExtinguisherWorking;
  final int scannerWorking;
  final int printerWorking;
  final int multiMediaProjectorWorking;
  final int ledTvForStudentWorking;

  // facilities Repairable
  final int blackboardsRepairable;
  final int whiteBoardsRepairable;
  final int smartBoardRepairable;
  final int noticeBoardRepairable;
  final int studentChairsSingleDeskRepairable;
  final int twoSeaterStudentDeskRepairable;
  final int threeSeaterStudentDeskRepairable;
  final int studentBenchesRepairable;
  final int teacherChairsRepairable;
  final int teacherTablesRepairable;
  final int almirahsRepairable;
  final int computersForLabRepairable;
  final int computersForOfficeRepairable;
  final int tabletSmartPhoneRepairable;
  final int laptopChromebookRepairable;
  final int fireExtinguisherRepairable;
  final int scannerRepairable;
  final int printerRepairable;
  final int multiMediaProjectorRepairable;
  final int ledTvForStudentRepairable;

  // facilities total count
  final int blackboardsTotal;
  final int whiteBoardsTotal;
  final int smartBoardTotal;
  final int noticeBoardTotal;
  final int studentChairsSingleDeskTotal;
  final int twoSeaterStudentDeskTotal;
  final int threeSeaterStudentDeskTotal;
  final int studentBenchesTotal;
  final int teacherChairsTotal;
  final int teacherTablesTotal;
  final int almirahsTotal;
  final int computersForLabTotal;
  final int computersForOfficeTotal;
  final int tabletSmartPhoneTotal;
  final int laptopChromebookTotal;
  final int fireExtinguisherTotal;
  final int scannerTotal;
  final int printerTotal;
  final int multiMediaProjectorTotal;
  final int ledTvForStudentTotal;

  AscSectionCEntity({
    this.id,
    this.ascId,
    required this.electricityAvailable,
    required this.reasonForNoElectricity,
    required this.statusOfElectrification,
    required this.electricitySource,
    required this.meterDetails,
    required this.noOfSolarPlates,
    required this.boundaryWallAvailable,
    required this.heightOfBoundaryWall,
    required this.conditionOfBoundaryWall,
    required this.waterAvailable,
    required this.studentToiletFacility,
    required this.staffToiletFacility,
    required this.functionalToiletConditions,
    required this.nonFunctionalToiletReasons,
    required this.rampAvailable,
    required this.handWashFacility,

    required this.drinkingWaterSource,
    required this.drinkingWaterProvisionMode,
    required this.toiletLockSystemAvailable,
    required this.specialNeedsToiletAvailable,
    required this.studentsCanLockToilet,
    required this.soapAvailableAtHandWash,
    required this.functionalStudentToilets,
    required this.nonFunctionalStudentToilets,
    required this.functionalStaffToilets,
    required this.nonFunctionalStaffToilets,
    required this.firstAidItemsAvailable,
    required this.libraryBooksCount,
    required this.sportsEquipmentAvailable,
    required this.treePlantationCount,
    required this.internetConnectionType,
    required this.internetSignalCoverage,
    required this.playGroundArea,

    required this.computerLabAvailable,
    required this.computerLabAttendantAvailable,
    required this.chemistryLabAvailable,
    required this.chemistryLabAttendantAvailable,
    required this.biologyLabAvailable,
    required this.biologyLabAttendantAvailable,
    required this.scienceLabAvailable,
    required this.scienceLabAttendantAvailable,
    required this.physicsLabAvailable,
    required this.physicsLabAttendantAvailable,
    required this.homeEconomicsLabAvailable,
    required this.homeEconomicsLabAttendantAvailable,
    required this.ictFacilityAvailable,
    required this.digitalFacilityForOnlineTeaching,
    required this.medicalFirstAidBox,
    required this.playGround,
    required this.library,
    required this.sportsEquipment,
    required this.treePlantation,
    required this.internetConnection,
    required this.mobileServiceAvailable,
    required this.hostel,
    required this.canteen,
    required this.auditorium,
    required this.noOfHostelRooms,
    required this.canteenAdministratedBy,
    required this.auditoriumScreenSoundSystem,

    //working
    required this.blackboardsWorking,
    required this.whiteBoardsWorking,
    required this.smartBoardWorking,
    required this.noticeBoardWorking,
    required this.studentChairsSingleDeskWorking,
    required this.twoSeaterStudentDeskWorking,
    required this.threeSeaterStudentDeskWorking,
    required this.studentBenchesWorking,
    required this.teacherChairsWorking,
    required this.teacherTablesWorking,
    required this.almirahsWorking,
    required this.computersForLabWorking,
    required this.computersForOfficeWorking,
    required this.tabletSmartPhoneWorking,
    required this.laptopChromebookWorking,
    required this.fireExtinguisherWorking,
    required this.scannerWorking,
    required this.printerWorking,
    required this.multiMediaProjectorWorking,
    required this.ledTvForStudentWorking,
    //repairable
    required this.blackboardsRepairable,
    required this.whiteBoardsRepairable,
    required this.smartBoardRepairable,
    required this.noticeBoardRepairable,
    required this.studentChairsSingleDeskRepairable,
    required this.twoSeaterStudentDeskRepairable,
    required this.threeSeaterStudentDeskRepairable,
    required this.studentBenchesRepairable,
    required this.teacherChairsRepairable,
    required this.teacherTablesRepairable,
    required this.almirahsRepairable,
    required this.computersForLabRepairable,
    required this.computersForOfficeRepairable,
    required this.tabletSmartPhoneRepairable,
    required this.laptopChromebookRepairable,
    required this.fireExtinguisherRepairable,
    required this.scannerRepairable,
    required this.printerRepairable,
    required this.multiMediaProjectorRepairable,
    required this.ledTvForStudentRepairable,
    //total
    required this.blackboardsTotal,
    required this.whiteBoardsTotal,
    required this.smartBoardTotal,
    required this.noticeBoardTotal,
    required this.studentChairsSingleDeskTotal,
    required this.twoSeaterStudentDeskTotal,
    required this.threeSeaterStudentDeskTotal,
    required this.studentBenchesTotal,
    required this.teacherChairsTotal,
    required this.teacherTablesTotal,
    required this.almirahsTotal,
    required this.computersForLabTotal,
    required this.computersForOfficeTotal,
    required this.tabletSmartPhoneTotal,
    required this.laptopChromebookTotal,
    required this.fireExtinguisherTotal,
    required this.scannerTotal,
    required this.printerTotal,
    required this.multiMediaProjectorTotal,
    required this.ledTvForStudentTotal,
  });
}