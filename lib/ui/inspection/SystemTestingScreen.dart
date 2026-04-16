
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/createinspection/CreateInspectionBloc.dart';
import 'package:morningstar/network_config/dio/api_service.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';
import 'package:morningstar/ui/inspection/PhotoRequiredScreen.dart';
import 'package:morningstar/widget/TestResultSuccessCard.dart';

import '../../utils/extensions.dart';

class SystemTestingScreen extends StatefulWidget {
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

  const SystemTestingScreen({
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
  });

  @override
  State<SystemTestingScreen> createState() => _SystemTestingScreenState();
}

class _SystemTestingScreenState extends State<SystemTestingScreen> {
  String? selectedSystemType;
  final systemTypes = ['Wet', 'Dry', 'Pre-action', 'Deluge'];

  final _sprinklerController = TextEditingController();
  final _testSummaryNotesController = TextEditingController();

  // --- Add a list to collect all test cards' results
  final List<Map<String, dynamic>> testResults = [
    {
      "title": "Water Flow Alarm Test",
      "result": "na",
      "alarmTime": "",
      "flowPressure": "",
      "failDesc": "",
    },
    {
      "title": "Pressure Switch Test",
      "result": "na",
      "alarmTime": "",
      "flowPressure": "",
      "failDesc": "",
    },
    {
      "title": "Control Valve Positions",
      "result": "na",
      "alarmTime": "",
      "flowPressure": "",
      "failDesc": "",
    },
    {
      "title": "Main Drain Test",
      "result": "na",
      "alarmTime": "",
      "flowPressure": "",
      "failDesc": "",
    },
    {
      "title": "Backflow Preventer",
      "result": "na",
      "alarmTime": "",
      "flowPressure": "",
      "failDesc": "",
    },
  ];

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

    super.initState();
  }

  @override
  void dispose() {
    _sprinklerController.dispose();
    _testSummaryNotesController.dispose();
    super.dispose();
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

      body: SafeArea(
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // ✅ Fixed Header (Not Scrollable)
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 22, 10, 6),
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
              const Center(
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

        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            "System Testing",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              fontFamily: 'Manrope',
              color: Color(0xFF212121),
            ),
          ),
        ),

        const SizedBox(height: 10),

        // ✅ Scroll Starts From Here
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  TestResultSuccessCard(
                    title: 'Water Flow Alarm Test',
                    subTitle: 'Alarm activates in 90 seconds of water flow',
                    onChanged: (result, alarmTime, flowPressure, failDesc) {
                      setState(() {
                        testResults[0] = {
                          "title": "Water Flow Alarm Test",
                          "result": result,
                          "alarmTime": alarmTime,
                          "flowPressure": flowPressure,
                          "failDesc": failDesc,
                        };
                      });
                    },
                  ),

                  TestResultSuccessCard(
                    title: 'Pressure Switch Test',
                    subTitle:
                    'Pressure switch operates at correct pressure differential',
                    onChanged: (result, alarmTime, flowPressure, failDesc) {
                      setState(() {
                        testResults[1] = {
                          "title": "Pressure Switch Test",
                          "result": result,
                          "alarmTime": alarmTime,
                          "flowPressure": flowPressure,
                          "failDesc": failDesc,
                        };
                      });
                    },
                  ),
                  TestResultSuccessCard(
                    title: 'Control Valve Positions',
                    subTitle: 'Main control valves operate smoothly',
                    onChanged: (result, alarmTime, flowPressure, failDesc) {
                      setState(() {
                        testResults[2] = {
                          "title": "Control Valve Positions",
                          "result": result,
                          "alarmTime": alarmTime,
                          "flowPressure": flowPressure,
                          "failDesc": failDesc,
                        };
                      });
                    },
                  ),
                  TestResultSuccessCard(
                    title: 'Main Drain Test',
                    subTitle: 'System maintains pressure during drain test',
                    onChanged: (result, alarmTime, flowPressure, failDesc) {
                      setState(() {
                        testResults[3] = {
                          "title": "Main Drain Test",
                          "result": result,
                          "alarmTime": alarmTime,
                          "flowPressure": flowPressure,
                          "failDesc": failDesc,
                        };
                      });
                    },
                  ),
                  TestResultSuccessCard(
                    title: 'Backflow Preventer',
                    subTitle: 'Backflow prevention device functioning properly',
                    onChanged: (result, alarmTime, flowPressure, failDesc) {
                      setState(() {
                        testResults[4] = {
                          "title": "Backflow Preventer",
                          "result": result,
                          "alarmTime": alarmTime,
                          "flowPressure": flowPressure,
                          "failDesc": failDesc,
                        };
                      });
                    },
                  ),
                  const SizedBox(height: 10),

                  const Text(
                    "Test Summary & Notes",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w300,
                      fontFamily: 'Manrope',
                      color: Color(0xFF212121),
                    ),
                  ),

                  const SizedBox(height: 10),

                  TextField(
                    controller: _testSummaryNotesController,
                    minLines: 4,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: "Additional Testing Notes",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),

                  const SizedBox(height: 100), // space for button
                ],
              ),
            ),
          ),
        ),

        // ✅ Bottom Button Fixed
        Padding(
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
                FocusScope.of(context).unfocus();

                bool allResultsFilled = true;

                for (final resultMap in testResults) {
                  final result =
                      resultMap["result"]?.toString().toLowerCase() ??
                          "";

                  if (result.isEmpty) {
                    allResultsFilled = false;
                    break;
                  }

                  if (result == "pass") {
                    if ((resultMap["alarmTime"] == null ||
                        resultMap["alarmTime"]
                            .toString()
                            .isEmpty) ||
                        (resultMap["flowPressure"] == null ||
                            resultMap["flowPressure"]
                                .toString()
                                .isEmpty)) {
                      allResultsFilled = false;
                      break;
                    }
                  } else if (result == "fail") {
                    if (resultMap["failDesc"] == null ||
                        resultMap["failDesc"].toString().isEmpty) {
                      allResultsFilled = false;
                      break;
                    }
                  }
                  // For "n/a" (or anything else), no fields required
                }

                if (!allResultsFilled) {
                  context.showSnackBar(
                    "Please complete all test results before proceeding",
                    isSuccess: false,
                  );
                  return;
                }

                if (_testSummaryNotesController.text.trim().isEmpty) {
                  context.showSnackBar(
                    "Please enter test summary notes",
                    isSuccess: false,
                  );
                  return;
                }

                // -- Proceed with navigation --
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder:
                        (_) => BlocProvider(
                      create:
                          (_) => CreateInspectionBloc(
                        MainRepository(ApiService()),
                      ),
                      child: PhotoRequiredScreen(
                        id: widget.id,
                        inspectionType: widget.inspectionType,
                        systemType: widget.systemType,
                        numberofSprinklerHeads:
                        widget.numberofSprinklerHeads,
                        waterPressure: widget.waterPressure,
                        lastInspectionDate:
                        widget.lastInspectionDate,
                        sprinklerHeadsClearResult:
                        widget.sprinklerHeadsClearResult,
                        pipesFittingsResult:
                        widget.pipesFittingsResult,
                        controlValvePositionsResult:
                        widget.controlValvePositionsResult,
                        alarmDevicesResult:
                        widget.alarmDevicesResult,
                        waterSupplyConnectionResult:
                        widget.waterSupplyConnectionResult,
                        pressureGaugesResult:
                        widget.pressureGaugesResult,
                        deficiencyNotes: widget.deficiencyNotes,
                        testResults: testResults,
                        testSummaryNotes:
                        _testSummaryNotesController.text
                            .trim(),
                      ),
                    ),
                  ),
                );
              },
              child: const Text(
                "Continue to photos",
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: 'Manrope',
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
    ),    );
  }
}
