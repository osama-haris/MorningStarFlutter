import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/inspectionDetail/InspectionDetailBloc.dart';
import 'package:morningstar/bloc/inspectionDetail/InspectionDetailState.dart';
import 'package:morningstar/bloc/startInspection/StartInspectionBloc.dart';
import 'package:morningstar/bloc/startInspection/StartInspectionState.dart';
import 'package:morningstar/main.dart';
import 'package:morningstar/ui/inspection/FireSprinklerScreen.dart';
import 'package:morningstar/ui/inspection/SmokeDectorScreen.dart';
import 'package:morningstar/utils/extensions.dart';
import '../../bloc/createinspection/CreateInspectionBloc.dart';
import '../../bloc/inspection/getInspectionListBloc.dart';
import '../../bloc/inspectionDetail/InspectionDetailEvent.dart';
import '../../bloc/startInspection/StartInspectionEvent.dart';
import '../../network_config/dio/api_service.dart';
import '../../network_config/repositories/main_repository.dart';
import '../../utils/AppLoader.dart';
import '../home/HomeScreen.dart';

class InspectionDetailScreen extends StatefulWidget {
  final String id;
  final bool isFromHome;

  const InspectionDetailScreen(
      {super.key, required this.id, required this.isFromHome});

  @override
  State<InspectionDetailScreen> createState() => _InspectionDetailScreenState();
}

class _InspectionDetailScreenState extends State<InspectionDetailScreen> {
  final List<TextEditingController> _controllers = List.generate(
    6,
        (_) => TextEditingController(),
  );
  bool isTypingOtp = false;
  bool otpSubmitted = false;
  late final bool isSelected;
  late final bool isFullWidth;
  String selectedType = "wet"; // sirf Wet selected

  @override
  void initState() {
    isFullWidth = false;
    isSelected = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<InspectionDetailBloc>().add(
        InspectionDetailEventRequested(id: widget.id),
      );
      AppLoader.show();
    });
    super.initState();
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
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 22, 1, 6),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () {
                          if (widget.isFromHome) {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (_) => HomeScreen(),
                              ),
                            );
                          } else {
                            Navigator.of(context).pop();
                          }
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
                        "Inspection Detail",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                          fontFamily: "Manrope",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: BlocConsumer<InspectionDetailBloc,
                    InspectionDetailState>(
                  listener: (context, state) {
                    if (state is InspectionDetailSuccess) {
                      AppLoader.dismiss();
                    } else if (state is InspectionDetailFailure) {
                      AppLoader.dismiss();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Error: ${state.error} (Code: ${state.statusCode})",
                          ),
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    if (state is InspectionDetailSuccess) {
                      final data = state.data;

                      return SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          children: [
                            const SizedBox(height: 20),
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: Colors.black38),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment
                                        .start,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(50),
                                        child: Image.asset(
                                          "assets/images/pngs/user_pic.png",
                                          width: 48,
                                          height: 48,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment
                                            .start,
                                        children: [
                                          Text(
                                            data.data.companyName ?? "-",
                                            style: const TextStyle(
                                              fontSize: 17,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF182B4D),
                                              fontFamily: "Manrope",
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            data.data.propertyAddress ?? "-",
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Colors.black54,
                                              fontFamily: "Manrope",
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Container(
                                    height: 1,
                                    color: Colors.grey.shade300,
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      // Property Type
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment
                                            .start,
                                        children: [
                                          const Padding(
                                            padding: EdgeInsets.only(bottom: 4),
                                            child: Text(
                                              "Property Type",
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.black,
                                                fontFamily: "Manrope",
                                              ),
                                            ),
                                          ),
                                          Container(
                                            width: 150,
                                            height: 32,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                            ),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius
                                                  .circular(8),
                                              border: Border.all(
                                                color: Colors.black26,
                                              ),
                                            ),
                                            child: DropdownButtonHideUnderline(
                                              child: DropdownButton<String>(
                                                isExpanded: true,
                                                alignment: Alignment.centerLeft,
                                                value: data.data.propertyType ??
                                                    "Commercial",
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.black,
                                                  fontFamily: "Manrope",
                                                ),
                                                items: [
                                                  DropdownMenuItem(
                                                    value: data.data
                                                        .propertyType ??
                                                        "Commercial",
                                                    child: Text(data.data
                                                        .propertyType ??
                                                        "Commercial"),
                                                  ),
                                                ],
                                                onChanged: null,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(width: 5),
                                      // Floor
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment
                                            .start,
                                        children: [
                                          const Padding(
                                            padding: EdgeInsets.only(bottom: 4),
                                            child: Text(
                                              "Floor",
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.black,
                                                fontFamily: "Manrope",
                                              ),
                                            ),
                                          ),
                                          Container(
                                            width: 150,
                                            height: 32,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                            ),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius
                                                  .circular(8),
                                              border: Border.all(
                                                color: Colors.black26,
                                              ),
                                            ),
                                            child: DropdownButtonHideUnderline(
                                              child: DropdownButton<String>(
                                                isExpanded: true,
                                                alignment: Alignment.centerLeft,
                                                value: data.data.floors
                                                    .toString() ?? "3",
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.black,
                                                  fontFamily: "Manrope",
                                                ),
                                                items: [
                                                  DropdownMenuItem(
                                                    value: data.data.floors
                                                        .toString() ?? "Wet",
                                                    child: Text(data.data.floors
                                                        .toString() ?? "Wet"),
                                                  ),
                                                ],
                                                onChanged: null,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: 24, bottom: 8),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Inspection Type:",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: "Manrope",
                                  ),
                                ),
                              ),
                            ),

                            // ------------- OTP & Top Cards --------
                            // Sirf tab dikhaye jab verify nahi hua & OTP submit nahi
                            if (data.data.is_verified != true &&
                                !otpSubmitted) ...[
                              SizedBox(
                                width: double.infinity,
                                height: 70,
                                child: Card(
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      children: [
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            "Fire Sprinkler Annual Inspection",
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontFamily: 'Manrope',
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            "120 Units",
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontFamily: 'Manrope',
                                              fontWeight: FontWeight.w200,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: double.infinity,
                                height: 70,
                                child: Card(
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      children: [
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            "NFPA & Tile 19 Complaint",
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontFamily: 'Manrope',
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            "120 Units",
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontFamily: 'Manrope',
                                              fontWeight: FontWeight.w200,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Column(
                                children: [
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      'Verification',
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: "Manrope",
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      'Ask building owner for OTP and enter Below',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w300,
                                        fontFamily: "Manrope",
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),


                              Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .spaceBetween,
                                children: List.generate(6, (index) {
                                  return SizedBox(
                                    width: 40,
                                    height: 40,
                                    child: TextField(
                                      controller: _controllers[index],
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w300,
                                        color: MyApp.primaryRed,
                                      ),
                                      textAlign: TextAlign.center,
                                      textAlignVertical: TextAlignVertical
                                          .center,
                                      keyboardType: TextInputType.number,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                      ],
                                      maxLength: 1,
                                      decoration: InputDecoration(
                                        counterText: '',
                                        contentPadding: EdgeInsets.zero,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                              8),
                                        ),
                                      ),
                                      onChanged: (value) {
                                        if (value.length == 1 && index < 5) {
                                          FocusScope.of(context).nextFocus();
                                        } else if (value.isEmpty && index > 0) {
                                          FocusScope.of(context)
                                              .previousFocus();
                                        }
                                        setState(() {
                                          isTypingOtp =
                                              _controllers.any((c) =>
                                              c.text.isNotEmpty);
                                        });
                                      },
                                    ),
                                  );
                                }),
                              ),
                              const SizedBox(height: 10),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Your Otp for inspection Start verification is ${data
                                      .data.otpCode ?? "  -"}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w700,
                                    fontFamily: "Manrope",
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),
                            ],

                            // ------------- INSPECTION TYPE CARDS ---------
                            // Jab verified ho / ya OTP submit ho to sirf ye show hoga
                            if (data.data.is_verified == true ||
                                otpSubmitted) ...[
                              Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .spaceEvenly,
                                children: [
                                  // WET CARD
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedType = "wet";
                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                FireSprinklerScreen(
                                                  id: widget.id,
                                                  inspectionType: "wet",
                                                ),
                                          ),
                                        );
                                      });
                                    },
                                    child: Container(
                                      width: isFullWidth
                                          ? MediaQuery
                                          .of(context)
                                          .size
                                          .width * 0.9
                                          : 160,
                                      height: 100,
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: selectedType == "wet"
                                            ? Colors.white
                                            : Colors.grey[200],
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: selectedType == "wet"
                                              ? Colors.red
                                              : Colors.grey,
                                          width: 2,
                                        ),
                                        boxShadow: selectedType == "wet"
                                            ? [
                                          BoxShadow(
                                            color: Colors.red.withOpacity(0.2),
                                            blurRadius: 4,
                                          ),
                                        ]
                                            : null,
                                      ),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment
                                            .center,
                                        children: [
                                          Image.asset(
                                            'assets/images/pngs/wet_icon.png',
                                            width: 32,
                                            height: 32,
                                            color: selectedType == "wet"
                                                ? Colors.red
                                                : Colors.grey,
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            'Wet',
                                            style: TextStyle(
                                              color: selectedType == "wet"
                                                  ? Colors.red
                                                  : Colors.grey[700],
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  // DRY CARD
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedType = "dry";
                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                FireSprinklerScreen(
                                                  id: widget.id,
                                                  inspectionType: "dry",
                                                ),
                                          ),
                                        );
                                      });
                                    },
                                    child: Container(
                                      width: isFullWidth
                                          ? MediaQuery
                                          .of(context)
                                          .size
                                          .width * 0.9
                                          : 160,
                                      height: 100,
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: selectedType == "dry"
                                            ? Colors.white
                                            : Colors.grey[200],
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: selectedType == "dry"
                                              ? Colors.red
                                              : Colors.grey,
                                          width: 2,
                                        ),
                                        boxShadow: selectedType == "dry"
                                            ? [
                                          BoxShadow(
                                            color: Colors.red.withOpacity(0.2),
                                            blurRadius: 4,
                                          ),
                                        ]
                                            : null,
                                      ),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment
                                            .center,
                                        children: [
                                          Image.asset(
                                            'assets/images/pngs/dry_icon.png',
                                            width: 32,
                                            height: 32,
                                            color: selectedType == "dry"
                                                ? Colors.red
                                                : Colors.grey,
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            'Dry',
                                            style: TextStyle(
                                              color: selectedType == "dry"
                                                  ? Colors.red
                                                  : Colors.grey[700],
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedType = "SmokeDetector";


                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder:
                                            (_) =>
                                            MultiBlocProvider(
                                              providers: [
                                                BlocProvider<
                                                    CreateInspectionBloc>(
                                                  create:
                                                      (_) =>
                                                      CreateInspectionBloc(
                                                        MainRepository(
                                                            ApiService()),
                                                      ),
                                                ),

                                              ],
                                              child: SmokedectorScreen(
                                                id: widget.id,
                                                inspectionType: "Smoke-Detector",
                                              ),
                                            ),
                                      ),
                                    );
                                  });
                                },
                                child: Container(
                                  width: isFullWidth
                                      ? MediaQuery
                                      .of(context)
                                      .size
                                      .width * 0.9
                                      : 300,
                                  height: 120,
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: selectedType == "SmokeDetector"
                                        ? Colors.white
                                        : Colors.grey[200],
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: selectedType == "SmokeDetector"
                                          ? Colors.red
                                          : Colors.grey,
                                      width: 2,
                                    ),
                                    boxShadow: selectedType == "SmokeDetector"
                                        ? [
                                      BoxShadow(
                                        color: Colors.red.withOpacity(0.2),
                                        blurRadius: 4,
                                      ),
                                    ]
                                        : null,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        'assets/images/pngs/pre_action.png',
                                        width: 32,
                                        height: 32,
                                        color: selectedType == "SmokeDetector"
                                            ? Colors.red
                                            : Colors.grey,
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Smoke Detector',
                                        style: TextStyle(
                                          color: selectedType == "SmokeDetector"
                                              ? Colors.red
                                              : Colors.grey[700],
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      );
                    }
                    // else agar loading ya failure hai to show loader or error
                    return const Center(child: CircularProgressIndicator());
                  },
                ),
              ),
              BlocConsumer<StartInspectionBloc, StartInspectionState>(
                listener: (context, state) {
                  if (state is StartInspectionLoading) {
                    AppLoader.show();
                  } else if (state is StartInspectionSuccess) {
                    AppLoader.dismiss();
                    context.showSnackBar(state.message,isSuccess: true);
                  } else if (state is StartInspectionFailure) {
                    AppLoader.dismiss();
                    context.showSnackBar(state.error);
                    if (state.statusCode == 404) {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) =>
                              BlocProvider(
                                create: (_) =>
                                    getInspectionListBloc(
                                      MainRepository(ApiService()),
                                    ),
                                child: HomeScreen(),
                              ),
                        ),
                      );
                    }
                  }
                },
                builder: (context, state) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 24,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: (!otpSubmitted && isTypingOtp)
                              ? primaryRed
                              : otpSubmitted
                              ? primaryRed
                              : Colors.grey.shade500,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: (!otpSubmitted && isTypingOtp)
                            ? () {
                          final otp =
                          _controllers.map((c) => c.text).join();
                          context
                              .read<StartInspectionBloc>()
                              .add(StartInspectionRequest(
                            propertyID: widget.id,
                            otp: otp,
                          ));
                          setState(() {
                            otpSubmitted = true;
                          });
                        }
                            : null,
                        child: Text(
                          otpSubmitted ? "Continue" : "Start Inspection",
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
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
    );
  }
}