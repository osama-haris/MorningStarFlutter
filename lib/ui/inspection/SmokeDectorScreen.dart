import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:morningstar/main.dart';
import 'package:morningstar/utils/MorningColor.dart';
import 'package:morningstar/widget/showConfirmDailog.dart';
import 'package:morningstar/widget/showConfirmPaymentDialog.dart';

import '../../bloc/completeInspectionsSignature/CompleteInspectionSignatureBloc.dart';
import '../../bloc/createdInspection/CreatedInspectionDetailBloc.dart';
import '../../bloc/createinspection/CreateInspectionBloc.dart';
import '../../bloc/createinspection/CreateInspectionEvent.dart';
import '../../bloc/createinspection/CreateInspectionState.dart';
import '../../bloc/inspection/getInspectionListBloc.dart';
import '../../network_config/dio/api_service.dart';
import '../../network_config/repositories/main_repository.dart';
import '../../utils/AppLoader.dart';
import '../../utils/extensions.dart';
import '../../widget/CheckCard.dart';
import '../../widget/SmokeFunctionalTestCard.dart';
import '../home/HomeScreen.dart';
import 'InspectionDetailScreen.dart';
import 'InspectionSummaryScreen.dart';

class RoomEntry {
  final String roomName;
  final int detectorCount;
  final String propertyType;
  final String status;

  RoomEntry({
    required this.roomName,
    required this.detectorCount,
    required this.propertyType,
    required this.status,
  });
}

class SmokedectorScreen extends StatefulWidget {
  final String id;
  final String inspectionType;

  const SmokedectorScreen({
    super.key,
    required this.id,
    required this.inspectionType,
  });

  @override
  State<SmokedectorScreen> createState() => _SmokedectorScreenState();
}

class _SmokedectorScreenState extends State<SmokedectorScreen> {
  List<RoomEntry> rooms = []; // Initially empty

  String? selectedInstallationType;
  final installationTypes = ['Ceiling', 'Wall'];
  String? selectedPowerSource;
  final powerSources = ['Battery', 'Hardwired', 'Hybrid'];
  String? selectedBatteryReplaced;
  final batteryReplacedOptions = ['Yes', 'No'];
  final _audible_alarmController = TextEditingController();
  final _detector_ExpiryDateController = TextEditingController();

  bool?
  test_button_functionResult; // null = not selected, true = Pass, false = Fail
  bool? interconnection_testResult;

  void _showAddRoomDialog() {
    final _roomController = TextEditingController();
    final _detectorController = TextEditingController();
    final _propertyTypeController = TextEditingController();
    final _statusController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Add Room',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Manrope',
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Room Name
                  TextField(
                    controller: _roomController,
                    decoration: InputDecoration(
                      labelText: 'Room Name',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Detector Count
                  TextField(
                    controller: _detectorController,
                    decoration: InputDecoration(
                      labelText: 'Detector Count',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly, // 🔥 only numbers
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Property Type (editable)
                  TextField(
                    controller: _propertyTypeController,
                    decoration: InputDecoration(
                      labelText: 'Property Type',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Status (editable)
                  TextField(
                    controller: _statusController,
                    decoration: InputDecoration(
                      labelText: 'Status',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  // Buttons Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text("Cancel"),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade600,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 12,
                          ),
                        ),
                        onPressed: () {
                          if (_roomController.text.trim().isEmpty ||
                              _detectorController.text.trim().isEmpty ||
                              _propertyTypeController.text.trim().isEmpty ||
                              _statusController.text.trim().isEmpty) {
                            // Basic validation: all fields required
                            return;
                          }
                          setState(() {
                            rooms.add(
                              RoomEntry(
                                roomName: _roomController.text.trim(),
                                detectorCount:
                                    int.tryParse(
                                      _detectorController.text.trim(),
                                    ) ??
                                    1,
                                propertyType:
                                    _propertyTypeController.text.trim(),
                                status: _statusController.text.trim(),
                              ),
                            );
                          });
                          Navigator.pop(ctx);
                        },
                        child: const Text("Done"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String normalizeInspectionType(String val) {
    switch (val.trim().toLowerCase()) {
      case 'wet':
        return 'Wet';
      case 'dry':
        return 'Dry';
      case 'Smoke-Detector':
        return 'Smoke-Detector';
      default:
        return val;
    }
  }
  void _submit() {
    FocusScope.of(context).unfocus();

    // ✅ Validation
    if (rooms.isEmpty) {
      context.showSnackBar("Please add at least one room",isSuccess: false);

     // _showError("Please add at least one room");
      return;
    }

    if (_audible_alarmController.text.trim().isEmpty) {
      context.showSnackBar("Enter audible alarm level",isSuccess: false);

     // _showError("Enter audible alarm level");
      return;
    }

    if (selectedBatteryReplaced == null) {
      context.showSnackBar("Select battery replaced option",isSuccess: false);
      return;
    }

    if (_detector_ExpiryDateController.text.trim().isEmpty) {
      context.showSnackBar("Select detector expiry date",isSuccess: false);
      return;
    }

    if (selectedPowerSource == null || selectedPowerSource!.isEmpty) {
      context.showSnackBar("Select power source",isSuccess: false);
      return;
    }

    if (selectedInstallationType == null || selectedInstallationType!.isEmpty) {
      context.showSnackBar("Select installation type",isSuccess: false);

      return;
    }

    if (interconnection_testResult == null) {
      context.showSnackBar("Select interconnection test result",isSuccess: false);
      return;
    }

    if (test_button_functionResult == null) {
      context.showSnackBar("Select test button function result",isSuccess: false);
      // _showError("Select test button function result");
      return;
    }

    // ✅ All good → API call
    context.read<CreateInspectionBloc>().add(
      CreateInspectionRequest(
        propertyId: widget.id,
        inspectionType: normalizeInspectionType(widget.inspectionType),

        rooms: rooms
            .map((r) => {
          "room_name": r.roomName,
          "detectors_count": r.detectorCount,
          "property_type": r.propertyType,
          "status": r.status,
        })
            .toList(),

        audible_alarm_level: _audible_alarmController.text.trim(),
        battery_replaced: selectedBatteryReplaced,
        detector_expiry: _detector_ExpiryDateController.text.trim(),
        installation_type: selectedInstallationType,
        power_source: selectedPowerSource,

        test_button_function: test_button_functionResult! ? "Pass" : "Fail",
        interconnection_test:
        interconnection_testResult! ? "Pass" : "Fail",

        // باقی fields same rehne do
        systemType: "",
        noOfSprinkleHeads: "",
        waterSupplyPressure: "",
        lastServiceDate: "",
        sprinklerHeadClear: "",
        pipesAndFitting: "",
        controlValvePositions: "",
        alarmDevices: "",
        waterSupplyConnections: "",
        pressureGauges: "",
        deficiencyNotes: "",
        testSummaryNotes: "",

        waterFlowResult: "",
        waterFlowAlarmTime: "",
        waterFlowPressure: "",
        waterFlowDescription: "",

        pressureSwitchResult: "",
        pressureSwitchAlarmTime: "",
        pressureSwitchPressure: "",
        pressureSwitchDescription: "",

        mainDrainTestResult: "",
        mainDrainTestAlarmTime: "",
        mainDrainTestPressure: "",
        mainDrainTestDescription: "",

        backflowPreventorResult: "",
        backflowPreventorAlarmTime: "",
        backflowPreventorPressure: "",
        backflowPreventorDescription: "",

        controlValvePositionsResult: "",
        controlValvePositionsAlarmTime: "",
        controlValvePositionsPressure: "",
        controlValvePositionsDescription: "",

        deficiencyList: null,
        systemOverviewPath: null,
        controlValuePath: null,
        waterSupplyPath: null,
        alarmPanelPath: null,
        isCompleted: true,
      ),
    );
  }

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      // <-- Yahan sirf aaj se aage
      lastDate: DateTime(2100),
      builder:
          (context, child) => Theme(
            data: Theme.of(context).copyWith(
              dialogBackgroundColor: Colors.white,
              colorScheme: const ColorScheme.light(
                primary: Color(0xFFE01818),
                onPrimary: Colors.white,
                onSurface: Colors.black,
              ),
            ),
            child: child!,
          ),
    );
    if (picked != null) {
      _detector_ExpiryDateController.text = DateFormat(
        'MM/dd/yyyy',
      ).format(picked);
      setState(() {});
    }
  }

  Widget _roomCard(RoomEntry entry, int index) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      color: MorningColor.white,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Column(
          children: [
            // 🔹 Row 1: Name + Detector + Delete
            Row(
              children: [
                // Room Name
                Expanded(
                  flex: 4,
                  child: Text(
                    entry.roomName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // Detector Count
                Expanded(
                  flex: 1,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.sensors, size: 18, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(
                        "${entry.detectorCount}",
                        style: const TextStyle(
                          fontSize: 14,
                          fontFamily: 'Manrope',
                        ),
                      ),
                    ],
                  ),
                ),

                // Delete Icon
                GestureDetector(
                  onTap: () {
                    setState(() {
                      rooms.removeAt(index);
                    });
                  },
                  child: const Icon(
                    Icons.cancel,
                    color: Color(0xFFD83A3A),
                    size: 24,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // 🔹 Row 2: Property Type + Status
            Row(
              children: [
                // Property Type
                Expanded(child: Row(
                  children: [
                    Text(
                      "Property Type :",
                      style: const TextStyle(
                        fontSize: 14,
                        fontFamily: 'Manrope',
                        color: Colors.black54,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.fromLTRB(5, 0, 0, 0),
                      child: Text(
                        entry.propertyType,
                        style: const TextStyle(
                          fontSize: 15,
                          fontFamily: 'Manrope',
                          color: Colors.black,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                )),

                Row(
                  children: [
                    Text(
                      "Status :",
                      style: const TextStyle(
                        fontSize: 14,
                        fontFamily: 'Manrope',
                        color: Colors.black54,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.fromLTRB(5, 0, 0, 0),
                      child:  Text(
                        entry.status,
                        style: const TextStyle(
                          fontSize: 14,
                          fontFamily: 'Manrope',
                          color: Colors.black,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),



                // Status
              ],
            ),
          ],
        ),
      ),
    );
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
      body: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Heading and back button with centered title
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 22, 1, 6),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () {
                          // Navigator.pop(context);
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder:
                                  (_) => BlocProvider(
                                    create:
                                        (_) => getInspectionListBloc(
                                          MainRepository(ApiService()),
                                        ),
                                    child: HomeScreen(),
                                  ),
                            ),
                          );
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
                        "Smoke Detector",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                          fontFamily: "Manrope",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 14, bottom: 8),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Dedector Survey:",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontFamily: "Manrope",
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      if (rooms.isEmpty)
                        Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Text(
                            "No room added",
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'Manrope',
                              fontWeight: FontWeight.w500,
                              color: Colors.grey,
                            ),
                          ),
                        )
                      else
                        ...rooms
                            .asMap()
                            .entries
                            .map((entry) => _roomCard(entry.value, entry.key))
                            .toList(),
                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        height: 70,
                        child: InkWell(
                          onTap: _showAddRoomDialog,
                          child: Card(
                            color: Colors.white,
                            child: DottedBorder(
                              color: Colors.grey.shade400,
                              dashPattern: const [5, 3],
                              strokeWidth: 1.5,
                              borderType: BorderType.RRect,
                              radius: const Radius.circular(7),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/images/pngs/plus.png",
                                      width: 20,
                                      height: 20,
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      'Add Room',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontFamily: 'Manrope',
                                        color: Colors.grey.shade400,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      Padding(
                        padding: const EdgeInsets.only(top: 14, bottom: 8),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Functional Testing:",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontFamily: "Manrope",
                            ),
                          ),
                        ),
                      ),

                      SmokeFunctionalTestCard(
                        title: "Test Button Function",

                        onResult: (result) {
                          setState(() {
                            test_button_functionResult = result;
                          });
                        },
                      ),

                      SmokeFunctionalTestCard(
                        title: "Inter Connection Test",
                        onResult: (result) {
                          setState(() {
                            interconnection_testResult = result;
                          });
                        },
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: 60,
                        child: Card(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 10,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                /// LEFT TEXT
                                Text(
                                  'Audible Alarm Level',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: 'Manrope',
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),

                                /// RIGHT SIDE → TextField + db
                                Row(
                                  children: [
                                    SizedBox(
                                      width: 50,
                                      height: 30,
                                      child: TextField(
                                        controller: _audible_alarmController,
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              5,
                                            ),
                                          ),
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 0,
                                              ),
                                        ),
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontFamily: 'Manrope',
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),

                                    Text(
                                      'db',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontFamily: 'Manrope',
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 5, 5, 5),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: const Text(
                            "Select Installation Type",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                              fontFamily: 'Manrope',
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.black12),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            isExpanded: true,
                            hint: const Text(
                              " likely ceiling,wall,other....",
                              style: TextStyle(
                                color: Color(0xFF414042),
                                fontFamily: 'Manrope',
                                fontSize: 16,
                              ),
                            ),
                            value: selectedInstallationType,
                            items:
                                installationTypes
                                    .map(
                                      (type) => DropdownMenuItem<String>(
                                        value: type,
                                        child: Text(
                                          type,
                                          style: const TextStyle(
                                            fontFamily: 'Manrope',
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                            onChanged:
                                (val) => setState(
                                  () => selectedInstallationType = val,
                                ),
                            icon: const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 5, 5, 5),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: const Text(
                            "Select Detector Expiry Date",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                              fontFamily: 'Manrope',
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      TextField(
                        controller: _detector_ExpiryDateController,
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          color: Color(0xFF414042),
                          fontSize: 14,
                        ),
                        readOnly: true,
                        decoration: InputDecoration(
                          hintText: "Select Expiry Date",
                          hintStyle: const TextStyle(
                            fontFamily: 'Manrope',
                            color: Color(0xFF414042),
                          ),
                          suffixIcon: IconButton(
                            onPressed: () => _pickDate(context),
                            icon: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12.0,
                                vertical: 12.0,
                              ),
                              child: Image.asset(
                                'assets/images/pngs/calender.png',
                                fit: BoxFit.fitHeight,
                                height: 15,
                                width: 15,
                              ),
                            ),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 12,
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
                        onTap: () => _pickDate(context),
                      ),
                      const SizedBox(height: 8),

                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 5, 5, 5),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: const Text(
                            "Select Power Source",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                              fontFamily: 'Manrope',
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.black12),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            isExpanded: true,
                            hint: const Text(
                              "likely battery, hardwired, other....",
                              style: TextStyle(
                                color: Color(0xFF414042),
                                fontFamily: 'Manrope',
                                fontSize: 16,
                              ),
                            ),
                            value: selectedPowerSource,
                            items:
                                powerSources
                                    .map(
                                      (type) => DropdownMenuItem<String>(
                                        value: type,
                                        child: Text(
                                          type,
                                          style: const TextStyle(
                                            fontFamily: 'Manrope',
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                            onChanged:
                                (val) =>
                                    setState(() => selectedPowerSource = val),
                            icon: const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 5, 5, 5),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: const Text(
                            "Select Battery Replacement Option",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                              fontFamily: 'Manrope',
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.black12),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            isExpanded: true,
                            hint:  Text(
                              "likely yes, no ,not applicable....",
                              style: TextStyle(
                                color: Color(0xFF414042),
                                fontFamily: 'Manrope',
                                fontSize: 16,
                              ),
                            ),
                            value: selectedBatteryReplaced,
                            items:
                                batteryReplacedOptions
                                    .map(
                                      (type) => DropdownMenuItem<String>(
                                        value: type,
                                        child: Text(
                                          type,
                                          style: const TextStyle(
                                            fontFamily: 'Manrope',
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                            onChanged:
                                (val) => setState(
                                  () => selectedBatteryReplaced = val,
                                ),
                            icon: const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      BlocConsumer<CreateInspectionBloc, CreateInspectionState>(
                        listener: (context, state) {
                          if (state is CreateInspectionSuccess) {
                            AppLoader.dismiss();
                            context.showSnackBar(
                              state.createInspection.message,
                              isSuccess: true,
                            );
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder:
                                    (_) => MultiBlocProvider(
                                      providers: [
                                        BlocProvider<
                                          CreatedInspectionDetailBloc
                                        >(
                                          create:
                                              (_) =>
                                                  CreatedInspectionDetailBloc(
                                                    MainRepository(
                                                      ApiService(),
                                                    ),
                                                  ),
                                        ),
                                        BlocProvider<
                                          CompleteInspectionSignatureBloc
                                        >(
                                          create:
                                              (_) =>
                                                  CompleteInspectionSignatureBloc(
                                                    MainRepository(
                                                      ApiService(),
                                                    ),
                                                  ),
                                        ),
                                      ],
                                      child: InspectionSummaryScreen(
                                        id: state.createInspection.data!.id,
                                      ),
                                    ),
                              ),
                            );

                            // Navigator.of(context).pushReplacement(
                            //   MaterialPageRoute(
                            //     builder: (_) => InspectionSummaryScreen(id: state.createInspection.id),
                            //   ),
                            // );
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
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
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


                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
