import 'package:rsu_mobile/models/item_model.dart';
import 'package:rsu_mobile/models/user_model.dart';


/// Created By: Amjad Jamali Created on 13-Aug-2025
class DummyData {

  static final bool debugMode = true;

  UserModel loginUser({required String username, required String password}){
    UserModel user = [
      UserModel(
        id: "1",
        name: "Isha",
        email: "isha@gmail.com",
        mobile: "0332-4555111",
        role: "Surveyor",
        password: "Tes@t123",
      ),
      UserModel(
        id: "2",
        name: "Bilawal Mehmood",
        email: "bilawal@gmail.com",
        mobile: "0332-4555111",
        role: "Surveyor",
        password: "Tes@t123",
        permissions: ['survey-list'],
      ),
      UserModel(
        id: "3",
        name: "Abdul Salam",
        email: "abdul@gmail.com",
        mobile: "0332-3131111",
        role: "Surveyor",
        password: "Tes@t123",
        permissions: ['survey-list', 'survey-view'],
      ),
      UserModel(
        id: "1",
        enumeratorCode:"123144560",
        supervisorCode: "56454546",
        address: "Village",
        name: "Amjad Ali",
        email: "amjad@gmail.com",
        mobile: "0332-3131111",
        role: "Enumerator",
        password: "Tes@t123",
        supervisorName: "Farmanullah Memon",
        permissions: [
          'district-fetch',
          'household-information-create',
          'household-information-view',
          'household-listing-fetch',
          'household-listing-view',
          "wash-information-create",
          "wash-information-view",
          "wash-sanitation-create",
          "wash-sanitation-view",
          "wash-water-create",
          "wash-water-view",
          "Planning",
          // "Implementation",
          // "Monitoring",
        ],
      ),
      UserModel(
        id: "5",
        name: "Afaque Ali",
        email: "afaque@gmail.com",
        mobile: "0332-4555111",
        role: "Admin",
        password: "Tes@t123",
      ),
    ].firstWhere((element) => element.email == username && element.password == password, orElse: ()=> UserModel());
    return user;
  }


  static List<ItemModel> get getSurveySections => [
    ItemModel('HH', 'Household Information'),
    ItemModel('HL', 'Household Listing'),
    ItemModel('ED', 'Education', subtitle: 'For Age 6 and Above'),
    ItemModel('EO', 'Employment And Occupation', subtitle: 'For Age 10 and Above'),
    ItemModel('AN', 'Vaccination Status', subtitle: 'For Children Under 5'),
    ItemModel('HC', 'Housing'),
    ItemModel('DR', 'Drainage'),
    ItemModel('HA', 'Household Assets'),
    ItemModel('TU', 'Transport Use'),
    ItemModel('HI', 'Household Income'),
    ItemModel('ST', 'Social Transfers'),
    ItemModel('EX', 'Household Expenditure'),
    ItemModel('HD', 'Household Debt'),
    ItemModel('HS', 'Health Status'),
    ItemModel('MR', 'Mortality Report'),
    ItemModel('FS', 'Financial Services'),
    // ItemModel('✓',''),
  ];

  static List<ItemModel> get getWashSurveySections => [
    ItemModel('WI', 'Wash Information'),
    ItemModel('WW', 'Wash Water'),
    ItemModel('WS', 'Wash Sanitation'),
  ];


  static List<ItemModel> get getRelationships => [
    ItemModel('1','Household Head'),
    ItemModel('2','Spouse(s)'),
    ItemModel('3','Son'),
    ItemModel('4','Daughter'),
    ItemModel('5','Grand Child'),
    ItemModel('6','Father'),
    ItemModel('7','Mother'),
    ItemModel('8','Brother'),
    ItemModel('9','Sister'),
    ItemModel('10','Niece'),
    ItemModel('11','Nephew'),
    ItemModel('12','Son in law'),
    ItemModel('13','Daughter in law'),
    ItemModel('14','Brother in law'),
    ItemModel('15','Sister in law'),
    ItemModel('16','Father in law'),
    ItemModel('17','Mother in law'),
    ItemModel('18','Grand Father'),
    ItemModel('19','Grand Mother'),
    ItemModel('20','Uncle'),
    ItemModel('21','Aunt'),
    ItemModel('22','Step child'),
    ItemModel('23','Adopted son'),
    ItemModel('24','Adopted Daughter'),
    ItemModel('25','Servants / their relatives'),
    ItemModel('26','Other relative'),
    ItemModel('27','Non-relative'),
    ItemModel('28','Step mother'),
    ItemModel('29','Step father'),
  ];

  static List<ItemModel> get getGenders => [
    ItemModel("1", "Male"),
    ItemModel("2", "Female"),
  ];

  static List<ItemModel> get getYesNoChoices => [
    ItemModel("1", "Yes"),
    ItemModel("0", "No")
  ];

  static List<ItemModel> get getMaritalStatuses => [
    ItemModel('1','Married'),
    ItemModel('2','Widow/ Widower'),
    ItemModel('3','Divorced'),
    ItemModel('4','Separated'),
    ItemModel('5','Never Married'),
  ];

  static List<ItemModel> get getInterviewResults => [
    // ItemModel("1", "Completed"),
    // ItemModel("2", "Partially Completed"),
    // ItemModel("4", "Respondent incapacitated/ No HH member at Home"),
    ItemModel("1", "Ongoing / Continue"),
    ItemModel("2", "Refused"),
    ItemModel("3", "Additional Room"),
    ItemModel("4", "Entire HH absent for extended period of time"),
    ItemModel("5", "Dwelling destroyed/ not found"),
    ItemModel("6", "Others"),
  ];


  static List<ItemModel> get getSchoolNonAttendanceReasons => [
    ItemModel("1", "Far away"),
    ItemModel("2", "Costly"),
    ItemModel("3", "Lack of male/female teachers"),
    ItemModel("4", "Quality of teaching"),
    ItemModel("5", "School building"),
    ItemModel("6", "Lack of boundary wall"),
    ItemModel("7", "Water and sanitation facilities"),
    ItemModel("8", "Child labor"),
    ItemModel("9", "Others"),
  ];

  static List<ItemModel> get getOccupations => [
    ItemModel("1", "Government service"),
    ItemModel("2", "Doctor"),
    ItemModel("3", "Engineer"),
    ItemModel("4", "Teacher"),
    ItemModel("5", "Midwife"),
    ItemModel("6", "LHW"),
    ItemModel("7", "LHV"),
    ItemModel("8", "Compounder"),
    ItemModel("9", "Peon"),
    ItemModel("10", "Mason"),
    ItemModel("11", "Tailor"),
    ItemModel("12", "Labourer"),
    ItemModel("13", "Shopkeeper"),
    ItemModel("14", "Carpenter"),
    ItemModel("15", "Metal work"),
    ItemModel("16", "Plumber"),
    ItemModel("17", "Electrician"),
    ItemModel("18", "Mechanic"),
    ItemModel("19", "Farmer/agriculture work"),
    ItemModel("20", "Cook"),
    ItemModel("21", "Mobile repair"),
    ItemModel("22", "Handicraft"),
    ItemModel("23", "Beautician"),
    ItemModel("24", "Barber"),
    ItemModel("25", "Security Guard"),
    ItemModel("26", "Others"),
  ];

  static List<ItemModel> get getTreatmentLocations => [
    ItemModel("1", "Sujawal"),
    ItemModel("2", "Thatta"),
    ItemModel("3", "Hyderabad"),
    ItemModel("4", "Karachi"),
    ItemModel("5", "Others"),
  ];

  static List<ItemModel> get getEducationLevels => [
    ItemModel("0", "None"),
    ItemModel("1", "Pre-school/Katchi"),
    ItemModel("2", "Primary (five years)"),
    ItemModel("3", "Lower Secondary"),
    ItemModel("4", "Upper Secondary"),
    ItemModel("5", "Higher Secondary"),
    ItemModel("6", "Graduate/Above"),
  ];

  static List<ItemModel> get getSchoolTypes => [
    ItemModel("1", "Government"),
    ItemModel("2", "Private"),
    ItemModel("3", "Madrassah"),
    ItemModel("4", "NGO run school"),
    ItemModel("5", "Others"),
  ];

  static List<ItemModel> get getDisabilityTypes => [
    ItemModel("1", "Mental disability"),
    ItemModel("2", "Physical disability"),
    ItemModel("3", "Speech & hearing disability"),
    ItemModel("4", "Visual disability"),
    ItemModel("5", "No disability"),
  ];


  ///Housing section HC section_________________________________________________________________________________________________________________________

  static List<ItemModel> get getTenureStatus => [
    ItemModel("1", "Own"),
    ItemModel("2", "Rent"),
    ItemModel("3", "Landlord Owned"),
    ItemModel("3", "Government"),
    ItemModel("3", "Gifted / NGO scheme"),
  ];

  static List<ItemModel> get getRoofMaterials => [
    ItemModel("1", "RCC / RBC"),
    ItemModel("2", "Wood / Bamboo"),
    ItemModel("3", "Sheet / Iron / Cement"),
    ItemModel("4", "T-Iron / Girder"),
    ItemModel("5", "Others"),
  ];

  static List<ItemModel> get getWallMaterials => [
    ItemModel("1", "Burnt Bricks / Blocks"),
    ItemModel("2", "Mud Bricks / Mud"),
    ItemModel("3", "Wood"),
    ItemModel("5", "Others"),
  ];

  static List<ItemModel> get getFloorTypes => [
    ItemModel("1", "Katcha"),
    ItemModel("2", "Pukka"),
  ];

  static List<ItemModel> get getRoomCounts => [
    ItemModel("1", "One"),
    ItemModel("2", "Two"),
    ItemModel("3", "Three"),
    ItemModel("4", "Four"),
    ItemModel("5", "Five and above"),
  ];

  static List<ItemModel> get getWaterSources => [
    ItemModel("1", "Tap Water"),
    ItemModel("2", "Hand Pump/Motor pump"),
    ItemModel("3", "Protected well"),
    ItemModel("4", "Unprotected well"),
    ItemModel("5", "Rainwater collection"),
    ItemModel("6", "Water truck"),
    ItemModel("7", "Bottled water"),
    ItemModel("8", "Surface water (canals/rivers/ponds)"),//Surface water (canals, rivers, ponds)
  ];


  static List<ItemModel> get getHandWashingPlaces => [
    ItemModel("1", "Fixed facility (sink/tap)"),
    ItemModel("2", "Mobile object (bucket/jug/kettle)"),
    ItemModel("3", "No handwashing place in dwelling/yard/plot"),
    ItemModel("4", "No permission to see"),
  ];

  static List<ItemModel> get getGarbageDisposalMethods => [
    ItemModel("1", "Collected by formal service provider"),
    ItemModel("2", "Collected by informal service provider"),
    ItemModel("3", "Disposed of in designated waste disposal area"),
    ItemModel("4", "Disposed of within household or yard or plot"),
    ItemModel("5", "Buried or burnt"),
    ItemModel("6", "Disposed elsewhere"),
    ItemModel("7", "Don't know"),
  ];

  static List<ItemModel> get getToiletTypes => [
    ItemModel("1", "Flush/pour-flush"),
    ItemModel("2", "Dry pit latrine"),
    ItemModel("3", "Bucket"),
    ItemModel("4", "Hanging toilet"),
    ItemModel("5", "No facilities/bush/field"),
  ];

  static List<ItemModel> get getLightingFuels => [
    ItemModel("1", "Electricity"),
    ItemModel("2", "Gas/oil"),
    ItemModel("3", "Wood/candle"),
    ItemModel("4", "Solar"),
    ItemModel("5", "Wind Turbine"),
    ItemModel("6", "Oil"),
    ItemModel("7", "Others"),
  ];

  static List<ItemModel> get getCookingFuels => [
    ItemModel("1", "Gas"),
    ItemModel("2", "Cow Dung"),
    ItemModel("3", "Wood / Sticks"),
    ItemModel("4", "Oil"),
    ItemModel("5", "Others"),
  ];

  static List<ItemModel> get getCookingAdditionalQuestions => [
    ItemModel("1", "Do you have a separate kitchen in the house"),
    ItemModel("2", "Does your stove have a chimney"),
  ];

  ///Drainage DR section_________________________________________________________________________________________________________________________

  static List<ItemModel> get getDrainageWasteWaterOptions => [
    ItemModel("1", "Piped drainage"),
    ItemModel("2", "Soak pit"),
    ItemModel("3", "Road side drain/nali"),
  ];

  static List<ItemModel> get getConstructionStatusOptions => [
    ItemModel("1", "Not started"),
    ItemModel("2", "Ongoing"),
    ItemModel("3", "Paused"),
    ItemModel("4", "Completed"),
  ];

  ///House Assets HA section_____________________________________________________________________________________________________________________

  static List<ItemModel> get getHouseholdAssets => [
    ItemModel("01", "Radio"),
    ItemModel("02", "Sewing Machine"),
    ItemModel("03", "Fan"),
    ItemModel("04", "Chair"),
    ItemModel("05", "Watch"),
    ItemModel("06", "Iron"),
    ItemModel("07", "Fridge"),
    ItemModel("08", "Television"),
    ItemModel("09", "Washing Machine"),
    ItemModel("10", "Air Cooler"),
    ItemModel("11", "Microwave Oven"),
    ItemModel("12", "Refrigerator"),
    ItemModel("13", "Air conditioner"),
    ItemModel("14", "Water Filter"),
    ItemModel("15", "Donkey Pump/Turbine"),
    ItemModel("16", "Bicycle"),
    ItemModel("17", "Motorcycle / Scooter"),
    ItemModel("18", "Animal-drawn Cart"),
    ItemModel("19", "Car/Truck/Bus/Van"),
    ItemModel("20", "Tractor"),
    ItemModel("21", "Boat with Motor"),
    ItemModel("22", "Tractor Trolley"),
    ItemModel("23", "Autorickshaw / Chingchi"),
    ItemModel("24", "Computer"),
    ItemModel("25", "Cell/Mobile Phone (Analog)"),
    ItemModel("26", "Cell/Mobile Phone (Touch Android)"),
  ];

  ///Transport Use TU section_________________________________________________________________________________________________________________________

  static List<ItemModel> get getTransportModes => [
    ItemModel("0", "None"),
    ItemModel("1", "Car / Motorcycle"),
    ItemModel("2", "Public Transport"),
    ItemModel("3", "Rickshaw / Chingchi"),
    ItemModel("4", "Walk"),
    ItemModel("5", "Donkey Cart"),
    ItemModel("6", "Others"),
  ];

  ///Household Income HI section_________________________________________________________________________________________________________________________

  static List<ItemModel> get getIncomeSources => [
    ItemModel("1", "Land Rent"),
    ItemModel("2", "Sale of Agricultural Produce"),
    ItemModel("3", "Sale of Livestock"),
    ItemModel("4", "Sale of Livestock Products"),
    ItemModel("5", "Business Profits"),
    ItemModel("6", "Remittance from abroad"),
    ItemModel("7", "Remittance from within Country"),
    ItemModel("8", "Salary (Government Employment)"),
    ItemModel("9", "Salary (Private Employment)"),
    ItemModel("10", "Daily Wages"),
    ItemModel("11", "Social Transfers"),
    ItemModel("12", "Scholarships"),
    ItemModel("13", "Others"),
  ];

  ///Household Expenditure EX section_________________________________________________________________________________________________________________________

  static List<ItemModel> get getMealFrequency => [
    ItemModel("1", "One meal in a day"),
    ItemModel("2", "Two meals in a day"),
    ItemModel("3", "Three meals in a day"),
  ];

  static List<ItemModel> get getExpenditureItems => [
    ItemModel("1", "Clothing"),
    ItemModel("2", "Medical Care"),
    ItemModel("3", "Education"),
  ];

  static List<ItemModel> get getConsumptionStatus => [
    ItemModel("1", "Paid And Consumed"),
    ItemModel("2", "Unpaid And Consumed"),
    ItemModel("3", "None"),
  ];

  ///Household Debt HD section_________________________________________________________________________________________________________________________

  static List<ItemModel> get getLoanSources => [
    ItemModel("a", "Relatives/friends/neighbors"),
    ItemModel("b", "Commercial Bank"),
    ItemModel("c", "Micro Finance Institutions"),
    ItemModel("d", "Informal Money lenders (arhti/beopari/landlords/shopkeepers)"),
    ItemModel("e", "Others"),
  ];

  static List<ItemModel> get getLoanTypes => [
    ItemModel("1", "Personal"),
    ItemModel("2", "With interest"),
    ItemModel("3", "Interest-free"),
  ];

  static List<ItemModel> get getDebtPaymentStatus => [
    ItemModel("1", "Yes wholly"),
    ItemModel("2", "Yes partly"),
    ItemModel("3", "No"),
  ];

  ///Health Status HS section_________________________________________________________________________________________________________________________

  static List<ItemModel> get getGeneralTreatmentSources => [
    ItemModel("1", "DHQ/THQ"),
    ItemModel("2", "Private Hospital"),
    ItemModel("3", "Rural Health Centre"),
    ItemModel("4", "Basic Health Unit"),
    ItemModel("5", "Private clinic"),
    ItemModel("6", "Hakeem"),
    ItemModel("7", "Traditional healer"),
  ];

  static List<ItemModel> get getFemaleTreatmentSources => [
    ItemModel("1", "DHQ/THQ"),
    ItemModel("2", "Private Hospital"),
    ItemModel("3", "Rural Health Centre"),
    ItemModel("4", "Basic Health Unit"),
    ItemModel("5", "Private clinic"),
    ItemModel("6", "Hakeem"),
    ItemModel("7", "Traditional healer"),
    ItemModel("8", "Dai or traditional birth attendant"),
    ItemModel("9", "Lady Health Worker"),
    ItemModel("10", "Lady Health Visitor"),
    ItemModel("11", "Relative / Friend / Neighbour"),
  ];

  static List<ItemModel> get getBirthLocations => [
    ItemModel("1", "DHQ/THQ"),
    ItemModel("2", "Private Hospital"),
    ItemModel("3", "Rural Health Centre"),
    ItemModel("4", "Basic Health Unit"),
    ItemModel("5", "Private clinic"),
    ItemModel("6", "Home"),
    ItemModel("7", "Others"),
  ];

  ///Mortality Report MR section_________________________________________________________________________________________________________________________

  static List<ItemModel> get getNoOfDeaths => [
    ItemModel('1', 'One'),
    ItemModel('2', 'Two'),
    ItemModel('3', 'Three'),
    ItemModel('4', 'Four'),
    ItemModel('5', 'Five or Above'),
  ];

  ///Financial section FS section_________________________________________________________________________________________________________________________

  static List<ItemModel> get getServiceUsability => [
    ItemModel('1', 'Very useful'),
    ItemModel('2', 'Somewhat useful'),
    ItemModel('3', 'Not useful'),
  ];

  static List<ItemModel> get getBankMobileOption => [
    ItemModel('1', 'Bank'),
    ItemModel('2', 'Mobile/Digital Money'),
    ItemModel('3', 'No'),
  ];


  /// Dummy Survey Listing____________________________________________________________________________


  ///District, Taluka, UC, Deh and Village dummy values

  static List<ItemModel> get districtItems => [
    ItemModel('01', 'Hyderabad'),
    ItemModel('02', 'Matiari'),
    ItemModel('03', 'Sujawal'),
    ItemModel('04', 'Tando Allahyar'),
    ItemModel('05', 'Tando Muhammad Khan'),
  ];

  static List<ItemModel> get talukaItems => [
    ItemModel('01', 'Latifabad'),
    ItemModel('02', 'Qasimabad'),
    ItemModel('03', 'Hyderabad City'),
    ItemModel('04', 'Tando Jam'),
    ItemModel('05', 'Hala'),
  ];

  static List<ItemModel> get ucItems => [
    ItemModel('01', 'UC Phuleli'),
    ItemModel('02', 'UC Hussainabad'),
    ItemModel('03', 'UC Giddu'),
    ItemModel('04', 'UC Sehrish Nagar'),
    ItemModel('05', 'UC Masu Bhurgri'),
  ];

  static List<ItemModel> get dehItems => [
    ItemModel('01', 'Deh Khokhar'),
    ItemModel('02', 'Deh Shah Bukhari'),
    ItemModel('03', 'Deh Haji Gul'),
    ItemModel('04', 'Deh Rind'),
    ItemModel('05', 'Deh Rahu'),
  ];

  static List<ItemModel> get villageItems => [
    ItemModel('01', 'Village Gul Muhammad'),
    ItemModel('02', 'Village Sher Khan'),
    ItemModel('03', 'Village Allah Dino'),
    ItemModel('04', 'Village Jhando Mari'),
    ItemModel('05', 'Village Bhurgri'),
  ];

  static List<ItemModel> get getDistrictsData => [
        ItemModel('1', 'Ghotki',subtitle: '1'),
  ];

  static List<ItemModel> get getTalukasData => [
        ItemModel('1', 'Ghotki',subtitle: '1'),
    ];

    static List<ItemModel> get getUCData => [
        ItemModel('1', 'KareemaBad',subtitle: '1')
    ];

    static List<ItemModel> get getDehData => [
        ItemModel('1', 'Ibraheem goth',subtitle: '1')
    ];

    static List<ItemModel> get getVillageData => [
        ItemModel('1', 'Bahadur mahar district and tehsil ghotki',subtitle: '1'),
        ItemModel('2', 'Shaikh Muhla district and tehsil ghotki',subtitle: '1'),
        ItemModel('3', 'Guddo Siyal district and tehsil ghotki',subtitle: '1'),
        ItemModel('4', 'Soomar goth district and tehsil ghotki',subtitle: '1'),
        ItemModel('5', 'Memon goth district and tehsil ghotki',subtitle: '1'),
        ItemModel('6', 'Bhutta goth district and tehsil ghotki',subtitle: '1'),
    ];

  List<ItemModel> generateMissionItems(String dehName) {
    return List<ItemModel>.generate(25, (index) {
      final itemNumber = index + 1;
      final formattedNumber = itemNumber.toString().padLeft(2, '0');
      return ItemModel(
        formattedNumber,
        "${dehName}_M$formattedNumber",
      );
    });
  }

  ////////////////// WASH WATER ///////////////////////

  static List<ItemModel> get getTypeOfWaterSources => [
    ItemModel('1', 'Tap water'),
    ItemModel('2', 'Hand pump'),
    ItemModel('3', 'Protected dug well'),
    ItemModel('4', 'Unprotected dug well '),
    ItemModel('5', 'Rainwater collection'),
    ItemModel('6', 'Surface water'),
  ];
  static List<ItemModel> get getUse => [
    ItemModel('1', 'Drinking only'),
    ItemModel('2', 'Drinking and domestic use (washing,cooking, etc.)'),
    ItemModel('3', 'Domestic use (washing, cooking, etc.) only'),
  ];
  static List<ItemModel> get getWaterStatus => [
    ItemModel('1', 'Fully functional'),
    ItemModel('2', 'Partly functional'),
    ItemModel('3', 'Non functional'),
  ];

  static List<ItemModel> get getReliabilityOfWaterSource => [
    ItemModel('1', 'Year-round'),
    ItemModel('2', 'Seasonal'),
  ];
  static List<ItemModel> get getOwnership => [
    ItemModel('1', 'Communal'),
    ItemModel('2', 'Private'),
  ];
  static List<ItemModel> get getWaterQualityMonitoring => [
    ItemModel(
        '1', 'Regular testing by the local authority in charge of testing'),
    ItemModel('2', 'Community based regular monitoring'),
    ItemModel('3', 'No regular monitoring'),
    ItemModel('4', 'No monitoring'),
  ];
  static List<ItemModel> get getWaterQuality => [
    ItemModel('1', 'Tested and safe for its uses'),
    ItemModel('2', 'Tested and unsafe for its uses'),
    ItemModel('3', 'Untested but considered safe for its uses'),
    ItemModel('4', 'Untested and considered unsafe for its uses'),
  ];
  static List<ItemModel> get getOperationAndMaintenance => [
    ItemModel('1', 'There are person(s)/committee formally assigned'),
    ItemModel('2',
        'In case of need, there is somebody the community or the individuals can easily hire'),
    ItemModel('3', 'Nobody oversees operation and maintenance.'),
  ];

  static List<ItemModel> get getSepticTanks => [
    ItemModel('1', 'availability'),
    ItemModel('2', 'design'),
    ItemModel('3', 'functionality'),
    ItemModel('4', 'cleaning'),
  ];
  static List<ItemModel> get getAffectedPastFloods => [
    ItemModel('1', 'Yes, with no damages'),
    ItemModel('2', 'Yes, with damages not compromising its functionality'),
    ItemModel('3',
        'Yes, with damages affecting its functionality but it was repaired'),
    ItemModel('4',
        'Yes, with damages affecting its functionality and it was not repaired'),
    ItemModel('5', 'No.'),
    ItemModel('6',
        'No, because it was made after the flood, but it is not clear if it is flood resilient'),
    ItemModel('7',
        'No, because it was made after the flood, and it is flood resilient '),
  ];


  ////////////////// WASH SANITATION ///////////////////////
  static List<ItemModel> get getTypeOfToiletFacility => [
    ItemModel('1', 'Flush/pour-flush'),
    ItemModel('2', 'Dry pit latrine'),
    ItemModel('3', 'Bucket '),
    ItemModel('4', 'Hanging toilet/hanging latrine'),
  ];

  static List<ItemModel> get getHasPitLatrinesOrSepticTanksBeenEmptied => [
    ItemModel('1', 'Yes, every time it is needed'),
    ItemModel('2', 'Yes, but not always on time'),
    ItemModel('3', 'Never emptied'),
  ];

  static List<ItemModel> get getPitOrSepticEmptyingInfo => [
    ItemModel('1', 'Removed by service provider'),
    ItemModel('2', 'Emptied by the household'),
    ItemModel('3', 'Others'),
    ItemModel('4', 'Don’t know'),
  ];

  static List<ItemModel> get getToiletFacilityWasAffectedByTheFloods => [
    ItemModel('1', 'Yes, with no damages'),
    ItemModel('2', 'Yes, with damages not compromising its functionality'),
    ItemModel('3',
        'Yes, with damages affecting its functionality but it was repaired'),
    ItemModel('4',
        'Yes, with damages affecting its functionality and it was not repaired'),
    ItemModel('5', 'No.'),
    ItemModel('6',
        'No, because it was made after the flood, but it is not clear if it is flood resilient'),
    ItemModel('7',
        'No, because it was made after the flood, and it is flood resilient '),
  ];


}
