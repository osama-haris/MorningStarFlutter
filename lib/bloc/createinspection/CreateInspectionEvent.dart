// import 'package:equatable/equatable.dart';
// import '../../network_config/dio/dio.dart';
//
// abstract class CreateInspectionEvent extends Equatable {
//   @override
//   List<Object?> get props => [];
// }
//
// class CreateInspectionRequest extends CreateInspectionEvent {
//   final String propertyId;
//   final String inspectionType;
//   final String systemType;
//   final String noOfSprinkleHeads;
//   final String waterSupplyPressure;
//   final String lastServiceDate;
//
//   final String sprinklerHeadClear;
//   final String pipesAndFitting;
//   final String controlValvePositions;
//   final String alarmDevices;
//   final String waterSupplyConnections;
//   final String pressureGauges;
//
//   final String deficiencyNotes;
//
//   /// Water flow test
//   final String waterFlowResult;
//   final String? waterFlowAlarmTime;
//   final String? waterFlowPressure;
//   final String? waterFlowDescription;
//
//   /// Pressure Switch
//   final String pressureSwitchResult;
//   final String? pressureSwitchAlarmTime;
//   final String? pressureSwitchPressure;
//   final String? pressureSwitchDescription;
//
//   /// Main Drain Test
//   final String mainDrainTestResult;
//   final String? mainDrainTestAlarmTime;
//   final String? mainDrainTestPressure;
//   final String? mainDrainTestDescription;
//
//   /// BackFlow Preventer
//   final String backflowPreventorResult;
//   final String? backflowPreventorAlarmTime;
//   final String? backflowPreventorPressure;
//   final String? backflowPreventorDescription;
//
//   /// Control Valve Positions
//   final String controlValvePositionsResult;
//   final String? controlValvePositionsAlarmTime;
//   final String? controlValvePositionsPressure;
//   final String? controlValvePositionsDescription;
//
//   final String testSummaryNotes;
//
//   //// Deficiency Details
//   final String deficiencyComponentArea;
//   final String deficiencyDescription;
//   final String deficiencySeverityLevel;
//   final bool deficiencyCorrectedOnSite;
//   final String? images;
//
//   final bool isCompleted;
//
//   /// File paths
//   final String? systemOverviewPath;
//   final String? controlValuePath;
//   final String? waterSupplyPath;
//   final String? alarmPanelPath;
//
//   // final String? images;
//
//   CreateInspectionRequest({
//     required this.propertyId,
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
//     required this.waterFlowResult,
//     this.waterFlowAlarmTime,
//     this.waterFlowPressure,
//     this.waterFlowDescription,
//     required this.pressureSwitchResult,
//     this.pressureSwitchAlarmTime,
//     this.pressureSwitchPressure,
//     this.pressureSwitchDescription,
//     required this.mainDrainTestResult,
//     this.mainDrainTestAlarmTime,
//     this.mainDrainTestPressure,
//     this.mainDrainTestDescription,
//     required this.backflowPreventorResult,
//     this.backflowPreventorAlarmTime,
//     this.backflowPreventorPressure,
//     this.backflowPreventorDescription,
//     required this.controlValvePositionsResult,
//     this.controlValvePositionsAlarmTime,
//     this.controlValvePositionsPressure,
//     this.controlValvePositionsDescription,
//     required this.testSummaryNotes,
//
//     required this.deficiencyComponentArea,
//     required this.deficiencyDescription,
//     required this.deficiencySeverityLevel,
//     required this.deficiencyCorrectedOnSite,
//     required this.images,
//
//     required this.isCompleted,
//     this.systemOverviewPath,
//     this.controlValuePath,
//     this.waterSupplyPath,
//     this.alarmPanelPath,
//     // this.images,
//   });
//
//   Future<FormData> toFormData() async {
//     final map = {
//       "property_id": propertyId,
//       "inspection_type": inspectionType,
//       "system_type": systemType,
//       "no_of_sprinkle_heads": noOfSprinkleHeads,
//       "water_supply_pressure": waterSupplyPressure,
//       "last_service_date": lastServiceDate,
//
//       "sprinkler_head_clear": sprinklerHeadClear,
//       "pipes_and_fitting": pipesAndFitting,
//       "control_valve_positions": controlValvePositions,
//       "alarm_devices": alarmDevices,
//       "water_supply_connections": waterSupplyConnections,
//       "pressure_gauges": pressureGauges,
//       "deficiency_notes": deficiencyNotes,
//
//       // ==== WATER FLOW TEST ====
//       "water_flow_test[result]": waterFlowResult,
//       if (waterFlowResult == "pass") ...{
//         if (waterFlowAlarmTime != null)
//           "water_flow_test[alarm_time]": waterFlowAlarmTime,
//         if (waterFlowPressure != null)
//           "water_flow_test[flow_pressure]": waterFlowPressure,
//       },
//       if (waterFlowResult == "fail") ...{
//         if (waterFlowDescription != null)
//           "water_flow_test[description]": waterFlowDescription,
//       },
//       // If N/A, skip details (only result)
//
//       // ==== PRESSURE SWITCH TEST ====
//       "pressure_switch_test[result]": pressureSwitchResult,
//       if (pressureSwitchResult == "pass") ...{
//         if (pressureSwitchAlarmTime != null)
//           "pressure_switch_test[alarm_time]": pressureSwitchAlarmTime,
//         if (pressureSwitchPressure != null)
//           "pressure_switch_test[flow_pressure]": pressureSwitchPressure,
//       },
//       if (pressureSwitchResult == "fail") ...{
//         if (pressureSwitchDescription != null)
//           "pressure_switch_test[description]": pressureSwitchDescription,
//       },
//
//       // ==== MAIN DRAIN TEST ====
//       "main_drain_test[result]": mainDrainTestResult,
//       if (mainDrainTestResult == "pass") ...{
//         if (mainDrainTestAlarmTime != null)
//           "main_drain_test[alarm_time]": mainDrainTestAlarmTime,
//         if (mainDrainTestPressure != null)
//           "main_drain_test[flow_pressure]": mainDrainTestPressure,
//       },
//       if (mainDrainTestResult == "fail") ...{
//         if (mainDrainTestDescription != null)
//           "main_drain_test[description]": mainDrainTestDescription,
//       },
//
//       // ==== BACKFLOW PREVENTOR TEST ====
//       "backflow_preventor[result]": backflowPreventorResult,
//       if (backflowPreventorResult == "pass") ...{
//         if (backflowPreventorAlarmTime != null)
//           "backflow_preventor[alarm_time]": backflowPreventorAlarmTime,
//         if (backflowPreventorPressure != null)
//           "backflow_preventor[flow_pressure]": backflowPreventorPressure,
//       },
//       if (backflowPreventorResult == "fail") ...{
//         if (backflowPreventorDescription != null)
//           "backflow_preventor[description]": backflowPreventorDescription,
//       },
//
//       // ==== CONTROL VALVE POSITIONS TEST ====
//       "control_valve_positions_test[result]": controlValvePositionsResult,
//       if (controlValvePositionsResult == "pass") ...{
//         if (controlValvePositionsAlarmTime != null)
//           "control_valve_positions_test[alarm_time]":
//               controlValvePositionsAlarmTime,
//         if (controlValvePositionsPressure != null)
//           "control_valve_positions_test[flow_pressure]":
//               controlValvePositionsPressure,
//       },
//       if (controlValvePositionsResult == "fail") ...{
//         if (controlValvePositionsDescription != null)
//           "control_valve_positions_test[description]":
//               controlValvePositionsDescription,
//       },
//
//       "test_summary_notes": testSummaryNotes,
//
//       "deficiency[component_area]": deficiencyComponentArea,
//       "deficiency[description]": deficiencyDescription,
//       "deficiency[severity_level]": deficiencySeverityLevel,
//       "deficiency[corrected_on_site]": deficiencyCorrectedOnSite,
//
//       "is_completed": isCompleted,
//     };
//
//     final formData = FormData.fromMap(map);
//
//     // ---- IMAGES ----
//     if (systemOverviewPath != null) {
//       formData.files.add(
//         MapEntry(
//           "system_overview",
//           await MultipartFile.fromFile(
//             systemOverviewPath!,
//             filename: systemOverviewPath!.split('/').last,
//           ),
//         ),
//       );
//     }
//     if (controlValuePath != null) {
//       formData.files.add(
//         MapEntry(
//           "control_value",
//           await MultipartFile.fromFile(
//             controlValuePath!,
//             filename: controlValuePath!.split('/').last,
//           ),
//         ),
//       );
//     }
//     if (waterSupplyPath != null) {
//       formData.files.add(
//         MapEntry(
//           "water_supply",
//           await MultipartFile.fromFile(
//             waterSupplyPath!,
//             filename: waterSupplyPath!.split('/').last,
//           ),
//         ),
//       );
//     }
//     if (alarmPanelPath != null) {
//       formData.files.add(
//         MapEntry(
//           "alarm_panel",
//           await MultipartFile.fromFile(
//             alarmPanelPath!,
//             filename: alarmPanelPath!.split('/').last,
//           ),
//         ),
//       );
//     }
//     // if (images != null) {
//     //   formData.files.add(
//     //     MapEntry(
//     //       "deficiency[images]",
//     //       await MultipartFile.fromFile(
//     //         images!,
//     //         filename: alarmPanelPath!.split('/').last,
//     //       ),
//     //     ),
//     //   );
//     // }
//
//     return formData;
//   }
// }

import 'package:equatable/equatable.dart';
import '../../network_config/dio/dio.dart';

abstract class CreateInspectionEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CreateInspectionRequest extends CreateInspectionEvent {
  final String propertyId;
  final String inspectionType;
  final String systemType;
  final String noOfSprinkleHeads;
  final String waterSupplyPressure;
  final String lastServiceDate;

  final String sprinklerHeadClear;
  final String? test_button_function;
  final String? interconnection_test;

  final String pipesAndFitting;
  final String controlValvePositions;
  final String alarmDevices;
  final String waterSupplyConnections;
  final String pressureGauges;

  final String deficiencyNotes;

  /// Water flow test
  final String waterFlowResult;
  final String? waterFlowAlarmTime;
  final String? waterFlowPressure;
  final String? waterFlowDescription;

  /// Pressure Switch
  final String pressureSwitchResult;
  final String? pressureSwitchAlarmTime;
  final String? pressureSwitchPressure;
  final String? pressureSwitchDescription;

  /// Main Drain Test
  final String mainDrainTestResult;
  final String? mainDrainTestAlarmTime;
  final String? mainDrainTestPressure;
  final String? mainDrainTestDescription;

  /// BackFlow Preventer
  final String backflowPreventorResult;
  final String? backflowPreventorAlarmTime;
  final String? backflowPreventorPressure;
  final String? backflowPreventorDescription;

  /// Control Valve Positions
  final String controlValvePositionsResult;
  final String? controlValvePositionsAlarmTime;
  final String? controlValvePositionsPressure;
  final String? controlValvePositionsDescription;

  final String testSummaryNotes;

  //// Deficiency Details
  final List<Map<String, dynamic>>? deficiencyList;
  final List<Map<String, dynamic>>? rooms;
  final String? audible_alarm_level;
  final String? battery_replaced;
  final String? detector_expiry;
  final String? installation_type;
  final String? power_source;

  final bool isCompleted;

  /// File paths
  final String? systemOverviewPath;
  final String? controlValuePath;
  final String? waterSupplyPath;
  final String? alarmPanelPath;

  // final String? images;

  CreateInspectionRequest({
    required this.propertyId,
    required this.inspectionType,
    required this.systemType,
    required this.noOfSprinkleHeads,
    required this.waterSupplyPressure,
    required this.lastServiceDate,
    required this.sprinklerHeadClear,
    required this.pipesAndFitting,
    required this.controlValvePositions,
    required this.alarmDevices,
    required this.waterSupplyConnections,
    required this.pressureGauges,
    required this.deficiencyNotes,
    required this.waterFlowResult,
    this.waterFlowAlarmTime,
    this.waterFlowPressure,
    this.waterFlowDescription,
    required this.pressureSwitchResult,
    this.pressureSwitchAlarmTime,
    this.pressureSwitchPressure,
    this.pressureSwitchDescription,
    required this.mainDrainTestResult,
    this.mainDrainTestAlarmTime,
    this.mainDrainTestPressure,
    this.mainDrainTestDescription,
    required this.backflowPreventorResult,
    this.backflowPreventorAlarmTime,
    this.backflowPreventorPressure,
    this.backflowPreventorDescription,
    required this.controlValvePositionsResult,
    this.controlValvePositionsAlarmTime,
    this.controlValvePositionsPressure,
    this.controlValvePositionsDescription,
    required this.testSummaryNotes,
    required this.deficiencyList,
    required this.rooms,
    this.test_button_function,
    this.interconnection_test,
    this.audible_alarm_level,
    this.battery_replaced,
    this.detector_expiry,
    this.installation_type,
    this.power_source,

    required this.isCompleted,
    this.systemOverviewPath,
    this.controlValuePath,
    this.waterSupplyPath,
    this.alarmPanelPath,
    // this.images,
  });

  Future<FormData> toFormData() async {
    final map = {
      "property_id": propertyId,
      "inspection_type": inspectionType,
      "system_type": systemType,
      "no_of_sprinkle_heads": noOfSprinkleHeads,
      "water_supply_pressure": waterSupplyPressure,
      "last_service_date": lastServiceDate,

      "sprinkler_head_clear": sprinklerHeadClear,
      "test_button_function":test_button_function,
      "interconnection_test": interconnection_test,

      "pipes_and_fitting": pipesAndFitting,
      "control_valve_positions": controlValvePositions,
      "alarm_devices": alarmDevices,
      "water_supply_connections": waterSupplyConnections,
      "pressure_gauges": pressureGauges,
      "deficiency_notes": deficiencyNotes,

      // ==== WATER FLOW TEST ====
      "water_flow_test[result]": waterFlowResult,
      if (waterFlowResult == "pass") ...{
        if (waterFlowAlarmTime != null)
          "water_flow_test[alarm_time]": waterFlowAlarmTime,
        if (waterFlowPressure != null)
          "water_flow_test[flow_pressure]": waterFlowPressure,
      },
      if (waterFlowResult == "fail") ...{
        if (waterFlowDescription != null)
          "water_flow_test[description]": waterFlowDescription,
      },
      // If N/A, skip details (only result)

      // ==== PRESSURE SWITCH TEST ====
      "pressure_switch_test[result]": pressureSwitchResult,
      if (pressureSwitchResult == "pass") ...{
        if (pressureSwitchAlarmTime != null)
          "pressure_switch_test[alarm_time]": pressureSwitchAlarmTime,
        if (pressureSwitchPressure != null)
          "pressure_switch_test[flow_pressure]": pressureSwitchPressure,
      },
      if (pressureSwitchResult == "fail") ...{
        if (pressureSwitchDescription != null)
          "pressure_switch_test[description]": pressureSwitchDescription,
      },

      // ==== MAIN DRAIN TEST ====
      "main_drain_test[result]": mainDrainTestResult,
      if (mainDrainTestResult == "pass") ...{
        if (mainDrainTestAlarmTime != null)
          "main_drain_test[alarm_time]": mainDrainTestAlarmTime,
        if (mainDrainTestPressure != null)
          "main_drain_test[flow_pressure]": mainDrainTestPressure,
      },
      if (mainDrainTestResult == "fail") ...{
        if (mainDrainTestDescription != null)
          "main_drain_test[description]": mainDrainTestDescription,
      },

      // ==== BACKFLOW PREVENTOR TEST ====
      "backflow_preventor[result]": backflowPreventorResult,
      if (backflowPreventorResult == "pass") ...{
        if (backflowPreventorAlarmTime != null)
          "backflow_preventor[alarm_time]": backflowPreventorAlarmTime,
        if (backflowPreventorPressure != null)
          "backflow_preventor[flow_pressure]": backflowPreventorPressure,
      },
      if (backflowPreventorResult == "fail") ...{
        if (backflowPreventorDescription != null)
          "backflow_preventor[description]": backflowPreventorDescription,
      },

      // ==== CONTROL VALVE POSITIONS TEST ====
      "control_valve_positions_test[result]": controlValvePositionsResult,
      if (controlValvePositionsResult == "pass") ...{
        if (controlValvePositionsAlarmTime != null)
          "control_valve_positions_test[alarm_time]":
              controlValvePositionsAlarmTime,
        if (controlValvePositionsPressure != null)
          "control_valve_positions_test[flow_pressure]":
              controlValvePositionsPressure,
      },
      if (controlValvePositionsResult == "fail") ...{
        if (controlValvePositionsDescription != null)
          "control_valve_positions_test[description]":
              controlValvePositionsDescription,
      },

      "test_summary_notes": testSummaryNotes,

      "deficiency": deficiencyList,

      "rooms": rooms,

      "audible_alarm_level": audible_alarm_level,
      "battery_replaced": battery_replaced,
      "detector_expiry": detector_expiry,
      "installation_type": installation_type,
      "power_source": power_source,

      "is_completed": isCompleted,
    };

    final formData = FormData.fromMap(map);

    // ---- IMAGES ----
    if (systemOverviewPath != null) {
      formData.files.add(
        MapEntry(
          "system_overview",
          await MultipartFile.fromFile(
            systemOverviewPath!,
            filename: systemOverviewPath!.split('/').last,
          ),
        ),
      );
    }
    if (controlValuePath != null) {
      formData.files.add(
        MapEntry(
          "control_value",
          await MultipartFile.fromFile(
            controlValuePath!,
            filename: controlValuePath!.split('/').last,
          ),
        ),
      );
    }
    if (waterSupplyPath != null) {
      formData.files.add(
        MapEntry(
          "water_supply",
          await MultipartFile.fromFile(
            waterSupplyPath!,
            filename: waterSupplyPath!.split('/').last,
          ),
        ),
      );
    }
    if (alarmPanelPath != null) {
      formData.files.add(
        MapEntry(
          "alarm_panel",
          await MultipartFile.fromFile(
            alarmPanelPath!,
            filename: alarmPanelPath!.split('/').last,
          ),
        ),
      );
    }
    // if (images != null) {
    //   formData.files.add(
    //     MapEntry(
    //       "deficiency[images]",
    //       await MultipartFile.fromFile(
    //         images!,
    //         filename: alarmPanelPath!.split('/').last,
    //       ),
    //     ),
    //   );
    // }

    return formData;
  }
}
