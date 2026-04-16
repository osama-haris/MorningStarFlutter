import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:morningstar/bloc/createdInspection/CreatedInspectionDetailBloc.dart';
import 'package:morningstar/bloc/createinspection/CreateInspectionBloc.dart';
import 'package:morningstar/utils/AppLoader.dart';
import 'package:morningstar/widget/PhotoSection.dart';

import '../../bloc/completeInspectionsSignature/CompleteInspectionSignatureBloc.dart';
import '../../bloc/createinspection/CreateInspectionEvent.dart';
import '../../bloc/createinspection/CreateInspectionState.dart';
import '../../network_config/dio/api_service.dart';
import '../../network_config/repositories/main_repository.dart';
import '../../utils/extensions.dart';
import '../../widget/DeficiencyCardData.dart';
import 'InspectionSummaryScreen.dart';

class PhotoRequiredScreen extends StatefulWidget {
  final String id;
  final String inspectionType;
  final String systemType;
  final String numberofSprinklerHeads;
  final String waterPressure;
  final String lastInspectionDate;
  final String sprinklerHeadsClearResult;
  final String pipesFittingsResult;
  final String controlValvePositionsResult;
  final String alarmDevicesResult;
  final String waterSupplyConnectionResult;
  final String pressureGaugesResult;
  final String deficiencyNotes;
  final List<Map<String, dynamic>> testResults;
  final String testSummaryNotes;

  const PhotoRequiredScreen({
    super.key,
    required this.id,
    required this.inspectionType,
    required this.systemType,
    required this.numberofSprinklerHeads,
    required this.waterPressure,
    required this.lastInspectionDate,
    required this.sprinklerHeadsClearResult,
    required this.pipesFittingsResult,
    required this.controlValvePositionsResult,
    required this.alarmDevicesResult,
    required this.waterSupplyConnectionResult,
    required this.pressureGaugesResult,

    required this.deficiencyNotes,
    required this.testResults,
    required this.testSummaryNotes,
  });

  @override
  State<PhotoRequiredScreen> createState() => _PhotoRequiredScreenState();
}

class _PhotoRequiredScreenState extends State<PhotoRequiredScreen> {
  String? selectedSystemType;
  bool showDeficiencyCard = false; // your state variable
  bool isDeficiencyCorrectedOnSite = false; // checkbox state
  List<String?> imagePaths = [null, null, null, null];
  XFile? deficiencyPhoto;
  List<DeficiencyCardData> _deficiencies = [];

  @override
  void initState() {
    print("Property_id: ${widget.id}");
    print("Inspection TYPE: ${widget.inspectionType}");
    print("systemType : ${widget.systemType}");
    print("numberofSprinklerHeads : ${widget.numberofSprinklerHeads}");
    print("waterPressure: ${widget.waterPressure}");
    print("sprinklerHeadsClearResult : ${widget.sprinklerHeadsClearResult}");
    print("pipesFittingsResult : ${widget.pipesFittingsResult}");
    print(
      "controlValvePositionsResult : ${widget.controlValvePositionsResult}",
    );
    print("alarmDevicesResult : ${widget.alarmDevicesResult}");
    print(
      "waterSupplyConnectionResult : ${widget.controlValvePositionsResult}",
    );
    print("pressureGaugesResult : ${widget.pressureGaugesResult}");
    print("deficiencyNotes : ${widget.deficiencyNotes}");
    print("testSummaryNotes : ${widget.testSummaryNotes}");
    print("testResults : ${widget.testResults}");

    _deficiencies.add(DeficiencyCardData()); // Always at least one card

    super.initState();
  }

  String? _getTestResult(
    List<Map<String, dynamic>> testResults,
    String testTitle,
    String key,
  ) {
    try {
      return testResults
          .firstWhere((e) => e['title'] == testTitle)[key]
          ?.toString();
    } catch (e) {
      return null;
    }
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    final testResults = widget.testResults;

    // Water Flow Alarm Test
    final waterFlowResult =
        _getTestResult(testResults, 'Water Flow Alarm Test', 'result') ?? "";
    final waterFlowAlarmTime =
        waterFlowResult == "pass"
            ? _getTestResult(testResults, 'Water Flow Alarm Test', 'alarmTime')
            : null;
    final waterFlowPressure =
        waterFlowResult == "pass"
            ? _getTestResult(
              testResults,
              'Water Flow Alarm Test',
              'flowPressure',
            )
            : null;
    final waterFlowDescription =
        waterFlowResult == "fail"
            ? _getTestResult(testResults, 'Water Flow Alarm Test', 'failDesc')
            : null;

    // Pressure Switch Test
    final pressureSwitchResult =
        _getTestResult(testResults, 'Pressure Switch Test', 'result') ?? "";
    final pressureSwitchAlarmTime =
        pressureSwitchResult == "pass"
            ? _getTestResult(testResults, 'Pressure Switch Test', 'alarmTime')
            : null;
    final pressureSwitchPressure =
        pressureSwitchResult == "pass"
            ? _getTestResult(
              testResults,
              'Pressure Switch Test',
              'flowPressure',
            )
            : null;
    final pressureSwitchDescription =
        pressureSwitchResult == "fail"
            ? _getTestResult(testResults, 'Pressure Switch Test', 'failDesc')
            : null;

    // Main Drain Test
    final mainDrainTestResult =
        _getTestResult(testResults, 'Main Drain Test', 'result') ?? "";
    final mainDrainTestAlarmTime =
        mainDrainTestResult == "pass"
            ? _getTestResult(testResults, 'Main Drain Test', 'alarmTime')
            : null;
    final mainDrainTestPressure =
        mainDrainTestResult == "pass"
            ? _getTestResult(testResults, 'Main Drain Test', 'flowPressure')
            : null;
    final mainDrainTestDescription =
        mainDrainTestResult == "fail"
            ? _getTestResult(testResults, 'Main Drain Test', 'failDesc')
            : null;

    // Backflow Preventor
    final backflowPreventorResult =
        _getTestResult(testResults, 'Backflow Preventer', 'result') ?? "";
    final backflowPreventorAlarmTime =
        backflowPreventorResult == "pass"
            ? _getTestResult(testResults, 'Backflow Preventer', 'alarmTime')
            : null;
    final backflowPreventorPressure =
        backflowPreventorResult == "pass"
            ? _getTestResult(testResults, 'Backflow Preventer', 'flowPressure')
            : null;
    final backflowPreventorDescription =
        backflowPreventorResult == "fail"
            ? _getTestResult(testResults, 'Backflow Preventer', 'failDesc')
            : null;

    // Control Valve Positions
    final controlValvePositionsResult =
        _getTestResult(testResults, 'Control Valve Positions', 'result') ?? "";
    final controlValvePositionsAlarmTime =
        controlValvePositionsResult == "pass"
            ? _getTestResult(
              testResults,
              'Control Valve Positions',
              'alarmTime',
            )
            : null;
    final controlValvePositionsPressure =
        controlValvePositionsResult == "pass"
            ? _getTestResult(
              testResults,
              'Control Valve Positions',
              'flowPressure',
            )
            : null;
    final controlValvePositionsDescription =
        controlValvePositionsResult == "fail"
            ? _getTestResult(testResults, 'Control Valve Positions', 'failDesc')
            : null;

    final inputDate = widget.lastInspectionDate; // "03/04/2026"
    final date = DateFormat('dd/MM/yyyy').parse(inputDate); // DateTime object
    // Ab yeh DateTime API ko de sakte hain ya iso string bhi bana sakte hain
    final isoDateString = date.toUtc().toIso8601String();
    context.read<CreateInspectionBloc>().add(
      CreateInspectionRequest(
        propertyId: widget.id,
        inspectionType: normalizeInspectionType(widget.inspectionType),
        systemType: widget.systemType,
        noOfSprinkleHeads: widget.numberofSprinklerHeads,
        waterSupplyPressure: widget.waterPressure,
        lastServiceDate: isoDateString,
        sprinklerHeadClear: widget.sprinklerHeadsClearResult,
        pipesAndFitting: widget.pipesFittingsResult,
        controlValvePositions: widget.controlValvePositionsResult,
        alarmDevices: widget.alarmDevicesResult,
        waterSupplyConnections: widget.waterSupplyConnectionResult,
        pressureGauges: widget.pressureGaugesResult,
        deficiencyNotes: widget.deficiencyNotes,
        testSummaryNotes: widget.testSummaryNotes,

        // =============== TESTS: Pass/Fail/NA ===============

        // WaterFlow
        waterFlowResult: waterFlowResult,
        waterFlowAlarmTime: waterFlowAlarmTime,
        waterFlowPressure: waterFlowPressure,
        waterFlowDescription: waterFlowDescription,

        // PressureSwitch
        pressureSwitchResult: pressureSwitchResult,
        pressureSwitchAlarmTime: pressureSwitchAlarmTime,
        pressureSwitchPressure: pressureSwitchPressure,
        pressureSwitchDescription: pressureSwitchDescription,

        // MainDrain
        mainDrainTestResult: mainDrainTestResult,
        mainDrainTestAlarmTime: mainDrainTestAlarmTime,
        mainDrainTestPressure: mainDrainTestPressure,
        mainDrainTestDescription: mainDrainTestDescription,

        // Backflow Preventor
        backflowPreventorResult: backflowPreventorResult,
        backflowPreventorAlarmTime: backflowPreventorAlarmTime,
        backflowPreventorPressure: backflowPreventorPressure,
        backflowPreventorDescription: backflowPreventorDescription,

        // Control Valve
        controlValvePositionsResult: controlValvePositionsResult,
        controlValvePositionsAlarmTime: controlValvePositionsAlarmTime,
        controlValvePositionsPressure: controlValvePositionsPressure,
        controlValvePositionsDescription: controlValvePositionsDescription,

        // =============== TESTS: Component/Area ===============
        deficiencyList:
            _deficiencies
                .map(
                  (d) => {
                    "component_area": d.componentAreaCtrl.text,
                    "description": d.descriptionCtrl.text,
                    "severity_level": d.severityLevelCtrl.text,
                    "corrected_on_site": d.isCorrectedOnSite,
                    // "image": d.photo?.path
                    "image": (d.photo != null && d.photo!.path.isNotEmpty) ? d.photo!.path : null
                    // Aap yeh path backend ko bhej sakte hain, ya phir aapko file ko multipart/form-data me convert karna padega depending on your API
                  },
                )
                .toList(),

        systemOverviewPath: (imagePaths[0]?.isNotEmpty ?? false) ? imagePaths[0] : null,
        controlValuePath:   (imagePaths[1]?.isNotEmpty ?? false) ? imagePaths[1] : null,
        waterSupplyPath:    (imagePaths[2]?.isNotEmpty ?? false) ? imagePaths[2] : null,
        alarmPanelPath:     (imagePaths[3]?.isNotEmpty ?? false) ? imagePaths[3] : null,
        isCompleted: true,
        rooms: null,
        battery_replaced: null,
        detector_expiry: null,
        installation_type: null,
        power_source: null,
        audible_alarm_level: null,
        test_button_function: null,
        interconnection_test: null,

      ),
    );
  }

  String normalizeInspectionType(String val) {
    switch (val.trim().toLowerCase()) {
      case 'wet':
        return 'Wet';
      case 'dry':
        return 'Dry';
      case 'pre-action':
        return 'Pre-Action';
      default:
        return val;
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryRed = const Color(0xFFE01818);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryRed,
        elevation: 0,
        centerTitle: true,
        toolbarHeight: 8,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Color(0xFFE01818),
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.light,
        ),
      ),
      backgroundColor: const Color(0xFFFDF8F6),
      body: Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
            child: Column(
              children: [

                Padding(
                  padding: const EdgeInsets.fromLTRB(1, 22, 1, 6),
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Image.asset(
                            "assets/images/pngs/btn_back.png",
                            width: 40,
                            height: 40,
                          ),
                        ),
                      ),
                      Center(
                        child: Text(
                          "Fire Sprinkler",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF182B4D),
                            fontFamily: "Manrope",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 2),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        PhotoSection(
                          onChanged: (paths) {
                            setState(() {
                              imagePaths = paths;
                            });
                          },
                        ),

                        // ==== YEH LINE (sab card dikhane ke liye): ====
                        ..._deficiencies
                            .asMap()
                            .entries
                            .map(
                              (entry) =>
                                  buildDeficiencyCard(entry.key, entry.value),
                            )
                            .toList(),

                        // ==== END ====
                        SizedBox(height: 17),
                        SizedBox(
                          width: 150,
                          height: 38,
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: Color(0xFFE01818),
                                width: 1.7,
                              ),
                              foregroundColor: const Color(0xFFE01818),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            // onPressed: () {
                            //   setState(() {
                            //     showDeficiencyCard = true;
                            //   });
                            // },
                            onPressed: () {
                              setState(() {
                                if (_deficiencies.length <= 4) {
                                  _deficiencies.add(DeficiencyCardData());
                                } else {
                                  context.showSnackBar(
                                    "Maximum 4 deficiencies can be added",
                                    isSuccess: false,
                                  );
                                }
                                //  _deficiencies.add(DeficiencyCardData());
                              });
                            },
                            icon: Icon(Icons.add, color: Color(0xFFE01818)),
                            label: const Text(
                              "Add Deficiency",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Manrope',
                                color: Color(0xFFE01818),
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
                BlocConsumer<CreateInspectionBloc, CreateInspectionState>(
                  listener: (context, state) {
                    if (state is CreateInspectionSuccess) {
                      AppLoader.dismiss();
                      context.showSnackBar(state.createInspection.message,isSuccess: true);
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder:
                              (_) => MultiBlocProvider(
                                providers: [
                                  BlocProvider<CreatedInspectionDetailBloc>(
                                    create:
                                        (_) => CreatedInspectionDetailBloc(
                                          MainRepository(ApiService()),
                                        ),
                                  ),
                                  BlocProvider<CompleteInspectionSignatureBloc>(
                                    create:
                                        (_) => CompleteInspectionSignatureBloc(
                                          MainRepository(ApiService()),
                                        ),
                                  ),
                                ],
                                child: InspectionSummaryScreen(
                                  id: state.createInspection.data!.id,
                                ),
                              ),
                        ),
                      );

                    } else if (state is CreateInspectionFailure) {
                      context.showSnackBar(state.error);
                      AppLoader.dismiss();
                    }
                    if (state is CreateInspectionLoading) {
                      AppLoader.show();
                    }
                  },
                  builder: (context, state) {
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(10, 10, 10, 20),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryRed,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            elevation: 0,
                          ),
                          onPressed: () {
                            _submit();

                            // Next button logic
                          },
                          child: const Text(
                            "Next",
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'Manrope',
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildDeficiencyCard(int idx, DeficiencyCardData cardData) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 0),
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(14),
      ),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(13, 10, 10, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title + Delete button (Never show delete for first card idx==0)
            Row(
              children: [
                Expanded(
                  child: Text(
                    "Deficiency",
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Manrope',
                      color: Color(0xFF212121),
                      fontSize: 16,
                    ),
                  ),
                ),
                // Delete button for all cards except the first
                if (idx != 0)
                  GestureDetector(
                    child: const Icon(
                      Icons.cancel,
                      color: Color(0xFFD83A3A),
                      size: 26,
                    ),
                    onTap: () {
                      setState(() {
                        cardData.dispose();
                        _deficiencies.removeAt(idx);
                      });
                    },
                  ),
              ],
            ),
            const SizedBox(height: 5),
            const Text(
              "Component/Area",

              style: TextStyle(
                color: Color(0xFF666666),
                fontSize: 14,
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 6),

            TextField(
              controller: cardData.componentAreaCtrl,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                hintText: "E.g. Control Valve, Sprinkler Head #5",
                hintStyle: TextStyle(
                  color: Color(0xFF666666),
                  fontFamily: 'Manrope',
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.black12),
                ),
              ),
            ),
            const SizedBox(height: 13),

            const Text(
              "Description",
              style: TextStyle(
                color: Color(0xFF666666),
                fontSize: 14,
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: cardData.descriptionCtrl,
              minLines: 2,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Describe the deficiency...",
                hintStyle: const TextStyle(
                  color: Color(0xFF666666),
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 13,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),
            const SizedBox(height: 13),
            const Text(
              "Severity Level",
              style: TextStyle(
                color: Color(0xFF666666),
                fontSize: 14,
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w300,
              ),
            ),

            Row(
              children: [
                SizedBox(
                  width: 150,
                  height: 35,
                  child: TextField(
                    controller: cardData.severityLevelCtrl,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "E.g. 4",
                      hintStyle: TextStyle(
                        color: Color(0xFF666666),
                        fontFamily: 'Manrope',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Colors.black12),
                      ),
                    ),
                  ),
                ),

                Checkbox(
                  value: cardData.isCorrectedOnSite,
                  onChanged: (_) {
                    setState(() {
                      cardData.isCorrectedOnSite = !cardData.isCorrectedOnSite;
                    });
                  },
                  side: BorderSide(color: Colors.black12, width: 1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const Text("Corrected on site"),
              ],
            ),
            const SizedBox(height: 13),

            // Photo
            DottedBorder(
              borderType: BorderType.RRect,
              dashPattern: [6, 4],
              radius: const Radius.circular(11),
              color: Colors.grey.shade400,
              child: InkWell(
                onTap: () async {
                  final ImageSource? source =
                      await showModalBottomSheet<ImageSource>(
                        context: context,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                        ),
                        builder:
                            (context) => SafeArea(
                              child: SizedBox(
                                height: 120,
                                child: Column(
                                  children: [
                                    ListTile(
                                      leading: const Icon(
                                        Icons.camera_alt,
                                        color: Color(0xFFE01818),
                                      ),
                                      title: const Text("Camera"),
                                      onTap:
                                          () => Navigator.pop(
                                            context,
                                            ImageSource.camera,
                                          ),
                                    ),
                                    ListTile(
                                      leading: const Icon(
                                        Icons.photo,
                                        color: Color(0xFFE01818),
                                      ),
                                      title: const Text("Gallery"),
                                      onTap:
                                          () => Navigator.pop(
                                            context,
                                            ImageSource.gallery,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                      );

                  if (source != null) {
                    final picker = ImagePicker();
                    final photo = await picker.pickImage(source: source);
                    if (photo != null)
                      setState(
                        () =>
                            // deficiencyPhoto = photo
                            cardData.photo = photo,
                      );
                  }
                },
                child: Container(
                  height: 75,
                  width: double.infinity,
                  alignment: Alignment.center,
                  child:
                      cardData.photo == null
                          // deficiencyPhoto == null
                          ? Column(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(
                                Icons.camera_alt_outlined,
                                size: 28,
                                color: Color(0xFFBABABA),
                              ),
                              SizedBox(height: 5),
                              Text(
                                "Upload Photo",
                                style: TextStyle(
                                  color: Color(0xFFBABABA),
                                  fontFamily: 'Manrope',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          )
                          : Row(
                            children: [
                              Image.file(
                                File(cardData.photo!.path), // <-- sahi hai ab!
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  cardData.photo!.name,
                                  // ya cardData.photo!.path.split('/').last
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.black54,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                  size: 20,
                                ),
                                onPressed:
                                    () => setState(() => cardData.photo = null),
                              ),
                            ],
                          ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
