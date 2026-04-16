import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/createinspection/CreateInspectionState.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';
import 'CreateInspectionEvent.dart';

class CreateInspectionBloc
    extends Bloc<CreateInspectionEvent, CreateInspectionState> {
  final MainRepository repository;

  CreateInspectionBloc(this.repository) : super(CreateInspectionInitial()) {
    on<CreateInspectionRequest>(_onCreateInspectionRequested);
  }

  Future<void> _onCreateInspectionRequested(
    CreateInspectionRequest event,
    Emitter<CreateInspectionState> emit,
  ) async {
    emit(CreateInspectionLoading());

    try {
      final request = CreateInspectionRequest(
        propertyId: event.propertyId,
        inspectionType: event.inspectionType,
        systemType: event.systemType,
        noOfSprinkleHeads: event.noOfSprinkleHeads,
        waterSupplyPressure: event.waterSupplyPressure,
        lastServiceDate: event.lastServiceDate,
        sprinklerHeadClear: event.sprinklerHeadClear,
        pipesAndFitting: event.pipesAndFitting,
        controlValvePositions: event.controlValvePositions,
        alarmDevices: event.alarmDevices,
        waterSupplyConnections: event.waterSupplyConnections,
        pressureGauges: event.pressureGauges,
        deficiencyNotes: event.deficiencyNotes,
        waterFlowResult: event.waterFlowResult,
        waterFlowAlarmTime: event.waterFlowAlarmTime,
        waterFlowPressure: event.waterFlowPressure,
        pressureSwitchResult: event.pressureSwitchResult,
        pressureSwitchAlarmTime: event.pressureSwitchAlarmTime,
        pressureSwitchPressure: event.pressureSwitchPressure,
        pressureSwitchDescription: event.pressureSwitchDescription,
        mainDrainTestResult: event.mainDrainTestResult,
        mainDrainTestAlarmTime: event.mainDrainTestAlarmTime,
        mainDrainTestPressure: event.mainDrainTestPressure,
        mainDrainTestDescription: event.mainDrainTestDescription,
        backflowPreventorResult: event.backflowPreventorResult,
        backflowPreventorAlarmTime: event.backflowPreventorAlarmTime,
        backflowPreventorPressure: event.backflowPreventorPressure,
        backflowPreventorDescription: event.backflowPreventorDescription,
        controlValvePositionsResult: event.controlValvePositionsResult,
        controlValvePositionsAlarmTime: event.controlValvePositionsAlarmTime,
        controlValvePositionsPressure: event.controlValvePositionsPressure,
        controlValvePositionsDescription: event.controlValvePositionsDescription,
        rooms: event.rooms,
        battery_replaced: event.battery_replaced,
        detector_expiry: event.detector_expiry,
        installation_type: event.installation_type,
        power_source: event.power_source,
        audible_alarm_level: event.audible_alarm_level,

        test_button_function: event.test_button_function,
        interconnection_test: event.interconnection_test,



        // images: event.images,
        testSummaryNotes: event.testSummaryNotes,
        deficiencyList: event.deficiencyList,
        waterFlowDescription: event.waterFlowDescription,

        isCompleted: event.isCompleted,
        systemOverviewPath: event.systemOverviewPath,
        controlValuePath: event.controlValuePath,
        waterSupplyPath: event.waterSupplyPath,
        alarmPanelPath: event.alarmPanelPath,
      );

      final response = await repository.createInspection(request);

      final inspectionsResponse = response.data;
      if (inspectionsResponse != null) {
        emit(CreateInspectionSuccess(inspectionsResponse));
      } else {
        emit(CreateInspectionFailure(e.toString()));
      }
    } catch (e) {
      emit(CreateInspectionFailure(e.toString()));
    }
  }
}
