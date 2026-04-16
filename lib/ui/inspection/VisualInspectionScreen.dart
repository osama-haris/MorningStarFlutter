import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:morningstar/ui/inspection/SystemTestingScreen.dart';

import '../../utils/extensions.dart';
import '../../widget/CheckCard.dart';
import 'FireSprinklerScreen.dart';

class VisualInspectionScreen extends StatefulWidget {
  final String id;
  final String inspectionType;
  final String systemType;
  final String numberofSprinklerHeads;
  final String waterPressure;
  final String lastInspectionDate;

  const VisualInspectionScreen({
    super.key,
    required this.id,
    required this.inspectionType,
    required this.systemType,
    required this.numberofSprinklerHeads,
    required this.waterPressure,
    required this.lastInspectionDate,
  });

  @override
  State<VisualInspectionScreen> createState() => _VisualInspectionScreenState();
}

class _VisualInspectionScreenState extends State<VisualInspectionScreen> {
  bool? sprinklerHeadsClearResult; // null = not selected, true = Pass, false = Fail
  bool? pipesFittingsResult;
  bool? controlValvePositionsResult;
  bool? alarmDevicesResult;
  bool? waterSupplyConnectionResult;
  bool? pressureGaugesResult;
  final _deficiencyNotesController = TextEditingController();

  @override
  void initState() {
    print("Property_id: ${widget.id}");
    print("Inspection TYPE: ${widget.inspectionType}");
    print("systemType : ${widget.systemType}");
    print("numberofSprinklerHeads : ${widget.numberofSprinklerHeads}");
    print("waterPressure: ${widget.waterPressure}");
    print("lastInspectionDate : ${widget.lastInspectionDate}");

    super.initState();
  }
  String boolToResult(bool? val) {
    if (val == true) return "Pass";
    if (val == false) return "Fail";
    return 'N/A';
  }
  @override
  void dispose() {
    _deficiencyNotesController.dispose();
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
                SizedBox(height: 2),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Visual Inspection",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Manrope',
                      color: Color(0xFF212121),
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Heading


                        CheckCard(
                          title: "Sprinkler Heads Clear",
                          subTitle: "18-inch maintained around sprinkler heads",
                          onResult: (result) {
                            setState(() {
                              sprinklerHeadsClearResult = result;
                            });
                          },
                        ),
                        CheckCard(
                          title: "Pipes & Fittings",
                          subTitle: "No visible leaks, corrosion, or physical damage",
                          onResult: (result) {
                            setState(() {
                              pipesFittingsResult = result;
                            });
                          },
                        ),
                        CheckCard(
                          title: "Control Valve Positions",
                          subTitle:
                          "All control valves in correct position and sealed",
                          onResult: (result) {
                            setState(() {
                              controlValvePositionsResult = result;
                            });
                          },
                        ),
                        CheckCard(
                          title: "Alarm Devices",
                          subTitle: "Water flow alarm and switches functional",
                          onResult: (result) {
                            setState(() {
                              alarmDevicesResult = result;
                            });
                          },
                        ),
                        CheckCard(
                          title: "Water Supply Connection",
                          subTitle: "Supply connection and pressure adequate",
                          onResult: (result) {
                            setState(() {
                              waterSupplyConnectionResult = result;
                            });
                          },
                        ),
                        CheckCard(
                          title: "Pressure Gauges",
                          subTitle: "All gauges readable and within normal range",
                          onResult: (result) {
                            setState(() {
                              pressureGaugesResult = result;
                            });
                          },
                        ),

                        const SizedBox(height: 10),
                        const Text(
                          "Visual Inspection",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w300,
                            fontFamily: 'Manrope',
                            color: Color(0xFF212121),
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _deficiencyNotesController,
                          keyboardType: TextInputType.text,
                          minLines: 4,
                          // Minimum 4 lines tall from start
                          maxLines: 4,
                          style: const TextStyle(
                            fontFamily: 'Manrope',
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                          ),
                          decoration: InputDecoration(
                            hintText: "Document any deficiency found...",
                            hintStyle: const TextStyle(
                              fontFamily: 'Manrope',
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            // 👇 Vertical padding barha diya (e.g., 24/28/32)
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 14, // adjust as you like: 24, 32 etc.
                              horizontal: 14,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(color: Colors.black12),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(color: Colors.black12),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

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

                                // 1️⃣ Required fields validation
                                if (_deficiencyNotesController.text.isEmpty) {
                                  context.showSnackBar("Please enter deficiency notes", isSuccess: false);
                                  return;
                                }

                                // 2️⃣ Boolean results validation (example: must be selected)
                                if (sprinklerHeadsClearResult == null) {
                                  context.showSnackBar("Please select Sprinkler Heads Clear result", isSuccess: false);
                                  return;
                                }
                                if (pipesFittingsResult == null) {
                                  context.showSnackBar("Please select Pipes & Fittings result", isSuccess: false);
                                  return;
                                }
                                if (controlValvePositionsResult == null) {
                                  context.showSnackBar("Please select Control Valve Positions result", isSuccess: false);
                                  return;
                                }
                                if (alarmDevicesResult == null) {
                                  context.showSnackBar("Please select Alarm Devices result", isSuccess: false);
                                  return;
                                }
                                if (waterSupplyConnectionResult == null) {
                                  context.showSnackBar("Please select Water Supply Connection result", isSuccess: false);
                                  return;
                                }
                                if (pressureGaugesResult == null) {
                                  context.showSnackBar("Please select Pressure Gauges result", isSuccess: false);
                                  return;
                                }

                                // ✅ Sab valid hai → navigate
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => SystemTestingScreen(
                                      id: widget.id,
                                      inspectionType: widget.inspectionType,
                                      systemType: widget.systemType,
                                      numberofSprinklerHeads: widget.numberofSprinklerHeads,
                                      waterPressure: widget.waterPressure,
                                      lastInspectionDate: widget.lastInspectionDate,
                                      sprinklerHeadsClearResult: boolToResult(sprinklerHeadsClearResult),
                                      pipesFittingsResult: boolToResult(pipesFittingsResult),
                                      controlValvePositionsResult: boolToResult(controlValvePositionsResult),
                                      alarmDevicesResult: boolToResult(alarmDevicesResult),
                                      waterSupplyConnectionResult: boolToResult(waterSupplyConnectionResult),
                                      pressureGaugesResult: boolToResult(pressureGaugesResult),
                                      deficiencyNotes: _deficiencyNotesController.text,
                                    ),
                                  ),
                                );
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
                        ),
                      ],
                    ),
                  ),
                ),
              ],


            ),
          ),
        ),
      ),
    );
  }
}
