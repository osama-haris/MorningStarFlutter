import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:morningstar/network_config/dio/api_service.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';
import 'package:morningstar/ui/home/HomeScreen.dart';
import 'package:morningstar/ui/inspection/InspectionDetailScreen.dart';
import 'package:morningstar/ui/inspection/VisualInspectionScreen.dart';

import '../../bloc/inspection/getInspectionListBloc.dart';
import '../../utils/extensions.dart';

class FireSprinklerScreen extends StatefulWidget {
  final String id;
  final String inspectionType;

  const FireSprinklerScreen({
    super.key,
    required this.id,
    required this.inspectionType,
  });

  @override
  State<FireSprinklerScreen> createState() => _FireSprinklerScreenState();
}

class _FireSprinklerScreenState extends State<FireSprinklerScreen> {
  String? selectedSystemType;
  final systemTypes = ['Wet', 'Dry', 'Pre-action', 'Deluge'];

  final _sprinklerController = TextEditingController();
  final waterPressureController = TextEditingController();
  final _lastServiceDateController = TextEditingController();

  @override
  void initState() {
    print("Property_id: ${widget.id}");
    print("Inspection TYPE: ${widget.inspectionType}");

    super.initState();
  }

  @override
  void dispose() {
    _sprinklerController.dispose();
    waterPressureController.dispose();
    _lastServiceDateController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate:DateTime.now(),
      lastDate: DateTime(2100),
      builder:
          (context, child) => Theme(
            data: Theme.of(context).copyWith(
              dialogBackgroundColor: Colors.white,
              colorScheme: ColorScheme.light(
                primary: const Color(0xFFE01818),
                onPrimary: Colors.white,
                onSurface: Colors.black,
              ),
            ),
            child: child!,
          ),
    );
    if (picked != null) {
      _lastServiceDateController.text = DateFormat('MM/dd/yyyy').format(picked);
      setState(() {});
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
      body: SafeArea(
        child: Column(
          children: [
            // Heading and fields scrollable
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 1,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Heading
                      Padding(
                        padding: const EdgeInsets.fromLTRB(1, 22, 1, 6),
                        child: Stack(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(
                                      builder:
                                          (_) => HomeScreen()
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
                      const SizedBox(height: 2),
                      const Text(
                        "System Type",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Manrope',
                          color: Color(0xFF212121),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "System Type",
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF676767),
                          fontFamily: 'Manrope',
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
                              "Select system type",
                              style: TextStyle(
                                color: Color(0xFF414042),
                                fontFamily: 'Manrope',
                                fontSize: 16,
                              ),
                            ),
                            value: selectedSystemType,
                            items:
                                systemTypes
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
                                    setState(() => selectedSystemType = val),
                            icon: const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 21),
                      const Text(
                        "Number Of Sprinkler Heads",
                        style: TextStyle(
                          fontSize: 13,

                          color: Color(0xFF676767),
                          fontFamily: 'Manrope',
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _sprinklerController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly, // 🔥 only numbers
                        ],
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          fontWeight: FontWeight.w300,
                          fontSize: 16,
                        ),
                        decoration: InputDecoration(
                          hintText: "Enter total count",
                          hintStyle: const TextStyle(
                            fontFamily: 'Manrope',
                            fontWeight: FontWeight.w300,

                            color: Colors.black,
                          ),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
                              vertical: 15.0,
                            ),
                            child: Image.asset(
                              'assets/images/pngs/drop_down.png',
                              fit: BoxFit.fitHeight,
                              height: 10,
                              width: 10,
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
                      ),
                      const SizedBox(height: 21),
                      const Text(
                        "Water Supply Pressure (PSI)",
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF676767),
                          fontFamily: 'Manrope',
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: waterPressureController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly, // 🔥 only numbers
                        ],
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                        decoration: InputDecoration(
                          hintText: "Enter pressure reading",
                          hintStyle: const TextStyle(
                            fontFamily: 'Manrope',
                            fontWeight: FontWeight.w300,
                            color: Colors.black,
                          ),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
                              vertical: 15.0,
                            ),
                            child: Image.asset(
                              'assets/images/pngs/drop_down.png',
                              fit: BoxFit.fitHeight,
                              height: 10,
                              width: 10,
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
                      ),
                      const SizedBox(height: 21),
                      const Text(
                        "Last Service Date",
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF676767),
                          fontFamily: 'Manrope',
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _lastServiceDateController,
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          fontWeight: FontWeight.w300,
                          fontSize: 16,
                        ),
                        readOnly: true,
                        decoration: InputDecoration(
                          hintText: "mm/dd/yyyy",
                          hintStyle: const TextStyle(
                            fontFamily: 'Manrope',
                            fontWeight: FontWeight.w300,
                            color: Colors.black,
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
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
            // Bottom Button - always fixed at bottom
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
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
                    // 2️⃣ Simple validation
                    if (_sprinklerController.text.isEmpty) {
                      context.showSnackBar("Please enter number of sprinkler heads", isSuccess: false);
                      return;
                    }

                    if (waterPressureController.text.isEmpty) {
                      context.showSnackBar("Please enter water supply pressure", isSuccess: false);
                      return;
                    }

                    if (_lastServiceDateController.text.isEmpty) {
                      context.showSnackBar("Please select last inspection date", isSuccess: false);
                      return;
                    }

                    if (selectedSystemType == null || selectedSystemType!.isEmpty) {
                      context.showSnackBar("Please select a system type", isSuccess: false);
                      return;
                    }

                    // 3️⃣ Sab valid hai → navigate
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => VisualInspectionScreen(
                          id: widget.id,
                          inspectionType: widget.inspectionType,
                          systemType: selectedSystemType!,
                          numberofSprinklerHeads: _sprinklerController.text,
                          waterPressure: waterPressureController.text,
                          lastInspectionDate: _lastServiceDateController.text,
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
    );
  }
}
