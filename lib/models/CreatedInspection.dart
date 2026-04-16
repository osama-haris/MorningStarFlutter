import 'package:morningstar/models/requests/login_data.dart';

// class CreatedInspection {
//   final int id;
//   final int propertyId;
//   final int inspectorId;
//   final String inspectionType;
//   final String systemType;
//   final int noOfSprinkleHeads;
//   final int waterSupplyPressure;
//   final DateTime? lastServiceDate;
//   final String sprinklerHeadClear;
//   final String pipesAndFitting;
//   final String controlValvePositions;
//   final String alarmDevices;
//   final String waterSupplyConnections;
//   final String pressureGauges;
//   final String deficiencyNotes;
//
//   // test blocks
//   final TestResultBlock? waterFlowTest;
//   final TestResultBlock? pressureSwitchTest;
//   final TestResultBlock? controlValvePostions; // spelling as per API
//   final TestResultBlock? mainDrainTest;
//   final TestResultBlock? backflowPreventor;
//
//   // SMoke detector specific
//   final String test_button_function;
//   final String interconnection_test;
//   final String audible_alarm_level;
//   final String battery_replaced;
//   final String detector_expiry;
//   final String installation_type;
//   final String power_source;
//   final List<String> rooms;
//
//   final String testSummaryNotes;
//
//   final List<String> systemOverview;
//   final List<String> controlValue;
//   final List<String> waterSupply;
//   final List<String> alarmPanel;
//
//   final DeficiencyBlock? deficiency;
//
//   final dynamic inspectorDigitalSignature;
//   final dynamic ownerDigitalSignature;
//   final bool isCompleted;
//   final DateTime createdAt;
//   final DateTime updatedAt;
//   final LoginData? inspector;
//   final PropertyBlock? property;
//
//   CreatedInspection({
//     required this.id,
//     required this.propertyId,
//     required this.inspectorId,
//     required this.inspectionType,
//     required this.systemType,
//     required this.noOfSprinkleHeads,
//     required this.waterSupplyPressure,
//     required this.lastServiceDate,
//     required this.sprinklerHeadClear,
//     required this.pipesAndFitting,
//     required this.controlValvePositions,
//     required this.alarmDevices,
//     required this.waterSupplyConnections,
//     required this.pressureGauges,
//     required this.deficiencyNotes,
//     this.waterFlowTest,
//     this.pressureSwitchTest,
//     this.controlValvePostions,
//     this.mainDrainTest,
//     this.backflowPreventor,
//     required this.testSummaryNotes,
//     required this.systemOverview,
//     required this.controlValue,
//     required this.waterSupply,
//     required this.alarmPanel,
//     this.deficiency,
//     this.inspectorDigitalSignature,
//     this.ownerDigitalSignature,
//     required this.isCompleted,
//     required this.createdAt,
//     required this.updatedAt,
//     this.inspector,
//     this.property,
//     this.test_button_function = "",
//     this.interconnection_test = "",
//     this.audible_alarm_level = "",
//     this.battery_replaced = "",
//     this.detector_expiry = "",
//     this.installation_type = "",
//     this.power_source = "",
//     this.rooms = const [],
//   });
//
//   factory CreatedInspection.fromJson(Map<String, dynamic> json) {
//     DateTime? parseDate(String? value) {
//       if (value == null || value.isEmpty) return null;
//       return DateTime.tryParse(value);
//     }
//
//     List<String> _toStringList(dynamic val) {
//       if (val == null) return [];
//       return List<String>.from(val.map((e) => e.toString()));
//     }
//
//     return CreatedInspection(
//       id: json['id'] ?? 0,
//       propertyId: json['property_id'] ?? 0,
//       inspectorId: json['inspector_id'] ?? 0,
//       inspectionType: json['inspection_type'] ?? '',
//       systemType: json['system_type'] ?? '',
//       noOfSprinkleHeads: json['no_of_sprinkle_heads'] ?? 0,
//       waterSupplyPressure: json['water_supply_pressure'] ?? 0,
//       lastServiceDate: parseDate(json['last_service_date']),
//       sprinklerHeadClear: json['sprinkler_head_clear'] ?? "",
//       pipesAndFitting: json['pipes_and_fitting'] ?? "",
//       controlValvePositions: json['control_valve_positions'] ?? "",
//       alarmDevices: json['alarm_devices'] ?? "",
//       waterSupplyConnections: json['water_supply_connections'] ?? "",
//       pressureGauges: json['pressure_gauges'] ?? "",
//       deficiencyNotes: json['deficiency_notes'] ?? "",
//
//       waterFlowTest:
//           json['water_flow_test'] != null
//               ? TestResultBlock.fromJson(json['water_flow_test'])
//               : null,
//       pressureSwitchTest:
//           json['pressure_switch_test'] != null
//               ? TestResultBlock.fromJson(json['pressure_switch_test'])
//               : null,
//       controlValvePostions:
//           json['control_valve_postions'] != null
//               ? TestResultBlock.fromJson(json['control_valve_postions'])
//               : null,
//       mainDrainTest:
//           json['main_drain_test'] != null
//               ? TestResultBlock.fromJson(json['main_drain_test'])
//               : null,
//       backflowPreventor:
//           json['backflow_preventor'] != null
//               ? TestResultBlock.fromJson(json['backflow_preventor'])
//               : null,
//
//       testSummaryNotes: json['test_summary_notes'] ?? "",
//
//       systemOverview: _toStringList(json['system_overview']),
//       controlValue: _toStringList(json['control_value']),
//       waterSupply: _toStringList(json['water_supply']),
//       alarmPanel: _toStringList(json['alarm_panel']),
//
//       deficiency:
//           json['deficiency'] != null
//               ? DeficiencyBlock.fromJson(json['deficiency'])
//               : null,
//
//       inspectorDigitalSignature: json['inspector_digital_signature'],
//       ownerDigitalSignature: json['owner_digital_signature'],
//       isCompleted: json['is_completed'] ?? false,
//       createdAt: parseDate(json['createdAt']) ?? DateTime.now(),
//       updatedAt: parseDate(json['updatedAt']) ?? DateTime.now(),
//
//       inspector:
//           json['inspector'] != null
//               ? LoginData.fromJson(json['inspector'])
//               : null,
//       property:
//           json['property'] != null
//               ? PropertyBlock.fromJson(json['property'])
//               : null,
//
//       test_button_function: json['test_button_function'] ?? "",
//       interconnection_test: json['interconnection_test'] ?? "",
//       audible_alarm_level: json['audible_alarm_level'] ?? "",
//       battery_replaced: json['battery_replaced'] ?? "",
//       detector_expiry: json['detector_expiry'] ?? "",
//       installation_type: json['installation_type'] ?? "",
//       power_source: json['power_source'] ?? "",
//       rooms:
//           (json['rooms'] as List?)?.map((e) => e.toString()).toList() ?? [],
//
//     );
//   }
// }




class CreatedInspection {
  final int id;
  final int propertyId;
  final int inspectorId;
  final String inspectionType;
  final String? systemType;
  final int? noOfSprinkleHeads;
  final int? waterSupplyPressure;
  final DateTime? lastServiceDate;
  final String? sprinklerHeadClear;
  final String? pipesAndFitting;
  final String? controlValvePositions;
  final String? alarmDevices;
  final String? waterSupplyConnections;
  final String? pressureGauges;
  final String? deficiencyNotes;

  // test blocks
  final TestResultBlock? waterFlowTest;
  final TestResultBlock? pressureSwitchTest;
  final TestResultBlock? controlValvePostions; // spelling as per API
  final TestResultBlock? mainDrainTest;
  final TestResultBlock? backflowPreventor;

  // New blocks -- single values
  final String? testSummaryNotes;
  final dynamic systemOverview;   // Can be Map, List, or keep as dynamic to avoid errors
  final dynamic controlValue;
  final dynamic waterSupply;
  final dynamic alarmPanel;

  // Deficiency as array
  final List<dynamic>? deficiency;

  // SMoke detector/other
  final String? testButtonFunction;
  final String? interconnectionTest;
  final String? audibleAlarmLevel;
  final String? batteryReplaced;
  final String? detectorExpiry;
  final String? installationType;
  final String? powerSource;
  final List<RoomBlock>? rooms; // map for rooms

  final dynamic inspectorDigitalSignature;
  final dynamic ownerDigitalSignature;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  final LoginData? inspector;
  final PropertyBlock? property;

  final String? inspectionPdfUrl;
  final String? inspectionPdfDownloadUrl;

  CreatedInspection({
    required this.id,
    required this.propertyId,
    required this.inspectorId,
    required this.inspectionType,
    this.systemType,
    this.noOfSprinkleHeads,
    this.waterSupplyPressure,
    this.lastServiceDate,
    this.sprinklerHeadClear,
    this.pipesAndFitting,
    this.controlValvePositions,
    this.alarmDevices,
    this.waterSupplyConnections,
    this.pressureGauges,
    this.deficiencyNotes,
    this.waterFlowTest,
    this.pressureSwitchTest,
    this.controlValvePostions,
    this.mainDrainTest,
    this.backflowPreventor,
    this.testSummaryNotes,
    this.systemOverview,
    this.controlValue,
    this.waterSupply,
    this.alarmPanel,
    this.deficiency,
    this.testButtonFunction,
    this.interconnectionTest,
    this.audibleAlarmLevel,
    this.batteryReplaced,
    this.detectorExpiry,
    this.installationType,
    this.powerSource,
    this.rooms,
    this.inspectorDigitalSignature,
    this.ownerDigitalSignature,
    required this.isCompleted,
    required this.createdAt,
    required this.updatedAt,
    this.inspector,
    this.property,
    this.inspectionPdfUrl,
    this.inspectionPdfDownloadUrl,
  });

  factory CreatedInspection.fromJson(Map<String, dynamic> json) {
    DateTime? parseDate(String? value) {
      if (value == null || value.isEmpty) return null;
      return DateTime.tryParse(value);
    }

    List<RoomBlock> parseRooms(dynamic value) {
      if (value == null || value is! List) return [];
      return value.map((e) => RoomBlock.fromJson(e as Map<String, dynamic>)).toList();
    }

    return CreatedInspection(
      id: json['id'] ?? 0,
      propertyId: json['property_id'] ?? 0,
      inspectorId: json['inspector_id'] ?? 0,
      inspectionType: json['inspection_type'] ?? '',
      systemType: json['system_type'],
      noOfSprinkleHeads: json['no_of_sprinkle_heads'],
      waterSupplyPressure: json['water_supply_pressure'],
      lastServiceDate: parseDate(json['last_service_date']),
      sprinklerHeadClear: json['sprinkler_head_clear'],
      pipesAndFitting: json['pipes_and_fitting'],
      controlValvePositions: json['control_valve_positions'],
      alarmDevices: json['alarm_devices'],
      waterSupplyConnections: json['water_supply_connections'],
      pressureGauges: json['pressure_gauges'],
      deficiencyNotes: json['deficiency_notes'],

      waterFlowTest: json['water_flow_test'] != null && json['water_flow_test'] is Map
          ? TestResultBlock.fromJson(json['water_flow_test'])
          : null,
      pressureSwitchTest: json['pressure_switch_test'] != null && json['pressure_switch_test'] is Map
          ? TestResultBlock.fromJson(json['pressure_switch_test'])
          : null,
      controlValvePostions: json['control_valve_postions'] != null && json['control_valve_postions'] is Map
          ? TestResultBlock.fromJson(json['control_valve_postions'])
          : null,
      mainDrainTest: json['main_drain_test'] != null && json['main_drain_test'] is Map
          ? TestResultBlock.fromJson(json['main_drain_test'])
          : null,
      backflowPreventor: json['backflow_preventor'] != null && json['backflow_preventor'] is Map
          ? TestResultBlock.fromJson(json['backflow_preventor'])
          : null,

      testSummaryNotes: json['test_summary_notes'],
      systemOverview: json['system_overview'],
      controlValue: json['control_value'],
      waterSupply: json['water_supply'],
      alarmPanel: json['alarm_panel'],

      deficiency: json['deficiency'] is List ? json['deficiency'] as List : null,

      testButtonFunction: json['test_button_function'],
      interconnectionTest: json['interconnection_test'],
      audibleAlarmLevel: json['audible_alarm_level']?.toString(),
      batteryReplaced: json['battery_replaced'],
      detectorExpiry: json['detector_expiry'],
      installationType: json['installation_type'],
      powerSource: json['power_source'],
      rooms: parseRooms(json['rooms']),

      inspectorDigitalSignature: json['inspector_digital_signature'],
      ownerDigitalSignature: json['owner_digital_signature'],
      isCompleted: json['is_completed'] ?? false,
      createdAt: parseDate(json['createdAt']) ?? DateTime.now(),
      updatedAt: parseDate(json['updatedAt']) ?? DateTime.now(),
      inspector: json['inspector'] != null ? LoginData.fromJson(json['inspector']) : null,
      property: json['property'] != null ? PropertyBlock.fromJson(json['property']) : null,
      inspectionPdfUrl: json['inspection_pdf_url'],
      inspectionPdfDownloadUrl: json['inspection_pdf_download_url'],
    );
  }
}

// Helper for rooms objects:
class RoomBlock {
  final String status;
  final String roomName;
  final String propertyType;
  final String detectorsCount;

  RoomBlock({
    required this.status,
    required this.roomName,
    required this.propertyType,
    required this.detectorsCount,
  });

  factory RoomBlock.fromJson(Map<String, dynamic> json) {
    return RoomBlock(
      status: json['status'] ?? "",
      roomName: json['room_name'] ?? "",
      propertyType: json['property_type'] ?? "",
      detectorsCount: json['detectors_count']?.toString() ?? "",
    );
  }
}

// Helper class for each test block
class TestResultBlock {
  final String? result;
  final String? alarmTime;
  final String? flowPressure;
  final String? description;

  TestResultBlock({
    this.result,
    this.alarmTime,
    this.flowPressure,
    this.description,
  });

  factory TestResultBlock.fromJson(Map<String, dynamic> json) {
    return TestResultBlock(
      result: json['result'],
      alarmTime: json['alarm_time'],
      flowPressure: json['flow_pressure'],
      description: json['description'],
    );
  }
}

// Deficiency model
class DeficiencyBlock {
  final List<String> images;
  final String? description;
  final String? componentArea;
  final String? severityLevel;
  final String? correctedOnSite;

  DeficiencyBlock({
    this.images = const [],
    this.description,
    this.componentArea,
    this.severityLevel,
    this.correctedOnSite,
  });

  factory DeficiencyBlock.fromJson(Map<String, dynamic> json) {
    return DeficiencyBlock(
      images:
          (json['images'] as List?)?.map((e) => e.toString()).toList() ?? [],
      description: json['description'],
      componentArea: json['component_area'],
      severityLevel: json['severity_level'],
      correctedOnSite: json['corrected_on_site'],
    );
  }
}

// Property block (partial example, fill as per needed)
class PropertyBlock {
  final int id;
  final String companyName;
  final String propertyAddress;
  final String buildingOccupancyType;
  final String propertyType;
  final int floors;
  final String type;
  final String typeOfService;
  final int userId;
  final String assignmentStatus;
  final DateTime? assignedAt;
  final DateTime? respondedAt;
  final DateTime? inspectionDate;
  final String? otpCode;
  final int inspectorId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final LoginData? user;
  final bool isVerified;

  PropertyBlock({
    required this.id,
    required this.companyName,
    required this.propertyAddress,
    required this.buildingOccupancyType,
    required this.propertyType,
    required this.floors,
    required this.type,
    required this.typeOfService,
    required this.userId,
    required this.assignmentStatus,
    this.assignedAt,
    this.respondedAt,
    this.inspectionDate,
    this.otpCode,
    required this.inspectorId,
    this.createdAt,
    this.updatedAt,
    this.user,
    this.isVerified = false,
  });

  factory PropertyBlock.fromJson(Map<String, dynamic> json) {
    DateTime? parseDate(String? value) {
      if (value == null || value.isEmpty) return null;
      return DateTime.tryParse(value);
    }

    return PropertyBlock(
      id: json['id'] ?? 0,
      companyName: json['company_name'] ?? '',
      propertyAddress: json['property_address'] ?? '',
      buildingOccupancyType: json['building_occupancy_type'] ?? '',
      propertyType: json['property_type'] ?? '',
      floors: json['floors'] ?? 0,
      type: json['type'] ?? '',
      typeOfService: json['type_of_service'] ?? '',
      userId: json['user_id'] ?? 0,
      assignmentStatus: json['assignment_status'] ?? '',
      assignedAt: parseDate(json['assigned_at']),
      respondedAt: parseDate(json['responded_at']),
      inspectionDate: parseDate(json['inspection_date']),
      otpCode: json['otp_code'],
      inspectorId: json['inspector_id'] ?? 0,
      createdAt: parseDate(json['createdAt']),
      updatedAt: parseDate(json['updatedAt']),
      user: json['user'] != null ? LoginData.fromJson(json['user']) : null,
      isVerified: json['is_verified'] ?? false,
    );
  }
}
