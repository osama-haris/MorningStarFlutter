import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/completeInspectionsSignature/CompleteInspectionSignatureBloc.dart';
import 'package:morningstar/bloc/completeInspectionsSignature/CompleteInspectionSignatureState.dart';
import 'package:morningstar/bloc/createdInspection/CreatedInspectionDetailBloc.dart';
import 'package:morningstar/bloc/createdInspection/CreatedInspectionDetailState.dart';
import 'package:morningstar/ui/home/HomeScreen.dart';
import 'package:morningstar/utils/extensions.dart';
import 'package:morningstar/widget/showSuccessDialog.dart';
import 'package:path_provider/path_provider.dart';
import '../../bloc/completeInspectionsSignature/CompleteInspectionSignatureEvent.dart';
import '../../bloc/createdInspection/CreatedInspectionDetailEvent.dart';
import '../../models/CreatedInspectionResponse.dart';
import '../../utils/AppLoader.dart';
import '../../widget/InspectionSummaryCard.dart';
import 'dart:convert';
import 'package:signature/signature.dart';

class InspectionSummaryScreen extends StatefulWidget {
  final int id;

  const InspectionSummaryScreen({super.key, required this.id});

  @override
  State<InspectionSummaryScreen> createState() =>
      _InspectionSummaryScreenState();
}

class _InspectionSummaryScreenState extends State<InspectionSummaryScreen> {
  String? selectedSystemType;
  bool showDeficiencyCard = false; // your state variable
  String? _signatureBase64;
  String? _signatureOwnerBase64;
  String propertyId = '';
  late CreatedInspectionResponse data;

  @override
  void initState() {
    print("Inspection id: ${widget.id}");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CreatedInspectionDetailBloc>().add(
        CreatedInspectionDetailEventRequested(id: widget.id),
      );
      AppLoader.show();
    });
    super.initState();
  }

  void _completeInspectionSignatureSubmission() async {
    // Ye dono lines add karo
    final adminPath = await saveBase64ImageToFile(
      _signatureBase64!,
      'admin_signature.png',
    );
    final ownerPath = await saveBase64ImageToFile(
      _signatureOwnerBase64!,
      'owner_signature.png',
    );

    print(" admin path   ${adminPath}");
    print("owner path kai ha ${ownerPath}");
    context.read<CompleteInspectionSignatureBloc>().add(
      CompleteInspectionSignRequest(
        propertyId: propertyId,
        adminSignaturePath: adminPath,
        ownserSignaturePath: ownerPath,
      ),
    );
  }

  Future<String> saveBase64ImageToFile(
    String base64String,
    String filename,
  ) async {
    final bytes = base64Decode(base64String);
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$filename');
    await file.writeAsBytes(bytes);
    return file.path;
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
          image: DecorationImage(
            image: AssetImage('assets/images/pngs/background.png'),
          ),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(1, 22, 1, 10),
                  child: Stack(
                    children: [

                      Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (_) => const HomeScreen(),
                              ),
                            );
                          },
                          child: Image.asset(
                            "assets/images/pngs/btn_back.png",
                            width: 35,
                            height: 35,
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
                const SizedBox(height: 2),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 0, 0, 10),
                    child: const Text(
                      "Inspection Summary",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Manrope',
                        color: Color(0xFF212121),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Heading
                        BlocConsumer<
                          CreatedInspectionDetailBloc,
                          CreatedInspectionDetailState
                        >(
                          listener: (context, state) {
                            if (state is CreatedInspectionDetailSuccess) {
                              AppLoader.dismiss();
                            }
                            if (state is CreatedInspectionDetailFailure) {
                              AppLoader.dismiss();
                              context.showSnackBar(
                                "Failed to load inspection details: ${state.error}",
                              );
                            }
                          },
                          builder: (context, state) {
                            if (state is CreatedInspectionDetailLoading) {
                              AppLoader.show();
                            }
                            if (state is CreatedInspectionDetailSuccess) {
                              final data = state.data;
                              propertyId = data.data!.id.toString();

                              final isSmoke =
                                  (data.data?.inspectionType ?? '')
                                      .toLowerCase() ==
                                  "smoke-detector";

                              return Column(
                                children: [
                                  InspectionSummaryCard(
                                    name: data.data!.property!.companyName,
                                    address:
                                        data.data!.property!.propertyAddress,
                                    propertyType:
                                        data.data!.property!.propertyType,
                                    systemType: data.data!.systemType ?? "",
                                    sprinklerCount:
                                        data.data!.noOfSprinkleHeads
                                            ?.toString() ??
                                        "",
                                    waterPressure:
                                        "${data.data?.waterSupplyPressure?.toString() ?? ""} PSI",
                                    overallStatus: "N/A",
                                    statusColor: const Color(0xFFE9C340),
                                    testResults: [],
                                  ),

                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        10,
                                        10,
                                        0,
                                        10,
                                      ),
                                      child: const Text(
                                        "Test Results",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontFamily: 'Manrope',
                                          fontSize: 18,
                                          color: Color(0xFF232528),
                                        ),
                                      ),
                                    ),
                                  ),

                                  if (isSmoke) ...[
                                    TestResultsListCard(
                                      testResults: const [
                                        "Test Button Function",
                                        "Interconnection Test",
                                        "Audible Alarm Level",
                                        "Battery Replaced Devices",
                                        "Detector Expiry",
                                        "Installation Type",
                                        "Power Source",
                                      ],
                                    ),
                                    // Deficiency Card ko HIDE kiya gaya, kuch nahin dikhayenge
                                  ] else ...[
                                    TestResultsListCard(
                                      testResults: const [
                                        "Sprinkler Heads Clear",
                                        "Pipes & Fittings Condition",
                                        "Control Valve Positions",
                                        "Alarm Devices",
                                        "Water Supply Connection",
                                        "Pressure Gauges",
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    // Deficiency Card SIRF non-smoke detectors ke liye show hoga
                                    Card(
                                      elevation: 0,
                                      color: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14),
                                        side: BorderSide(
                                          color: Colors.grey.shade200,
                                          width: 1,
                                        ),
                                      ),
                                      margin: const EdgeInsets.only(
                                        bottom: 16,
                                        top: 2,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 18,
                                          vertical: 17,
                                        ),
                                        child: Row(
                                          children: [
                                            const Text(
                                              "Deficiency #1",
                                              style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w700,
                                                fontFamily: 'Manrope',
                                                color: Color(0xFF111111),
                                              ),
                                            ),
                                            const Spacer(),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 5,
                                                    horizontal: 17,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: const Color(
                                                  0xFFE9C340,
                                                ).withOpacity(0.19),
                                                borderRadius:
                                                    BorderRadius.circular(7),
                                              ),
                                              child: Text(
                                                'Minor',
                                                style: TextStyle(
                                                  color: Colors.yellow[800],
                                                  fontWeight: FontWeight.w400,
                                                  fontFamily: 'Manrope',
                                                  fontSize: 15,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],

                                  const SizedBox(height: 10),
                                ],
                              );
                            }
                            return Container();
                          },
                        ),

                        const Padding(
                          padding: EdgeInsets.fromLTRB(10, 10, 0, 5),
                          child: Text(
                            "Digital Signature",
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontFamily: 'Manrope',
                              fontSize: 18,
                              color: Color(0xFF232528),
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.fromLTRB(10, 0, 0, 10),
                          child: Text(
                            "inspector Signature",
                            style: TextStyle(
                              fontWeight: FontWeight.w300,
                              fontFamily: 'Manrope',
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            showSignatureDialog(
                              context,
                              onSave: (signatureBase64) {
                                setState(() {
                                  _signatureBase64 = signatureBase64;
                                });
                              },
                            );
                          },
                          child:
                              _signatureBase64 == null
                                  ? _buildSignaturePlaceholder()
                                  : _buildSignaturePreview(),
                        ),

                        const SizedBox(height: 10),
                        const Padding(
                          padding: EdgeInsets.fromLTRB(10, 0, 0, 10),
                          child: Text(
                            "Building Owner Signature",
                            style: TextStyle(
                              fontWeight: FontWeight.w300,
                              fontFamily: 'Manrope',
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            showSignatureDialog(
                              context,
                              onSave: (signatureBase64) {
                                setState(() {
                                  _signatureOwnerBase64 = signatureBase64;
                                });
                              },
                            );
                          },
                          child:
                              _signatureOwnerBase64 == null
                                  ? _buildSignaturePlaceholder()
                                  : _buildSignatureOwnerPreview(),
                        ),
                        // ==== ADD THIS FOR SNACKBAR SPACE ====
                        const SizedBox(height: 60),
                      ],
                    ),
                  ),
                ),
                BlocConsumer<
                  CompleteInspectionSignatureBloc,
                  CompleteInspectionSignatureState
                >(
                  listener: (context, state) {
                    if (state is CompleteInspectionSignatureLoading) {
                      AppLoader.show();
                    }
                    if (state is CompleteInspectionSignatureFailure) {
                      AppLoader.dismiss();
                      print(" kia maslha han bhai${state.error}");

                      context.showSnackBar(
                        "Failed to complete inspection: ${state.error}",
                        // SnackBar floating behavior default/fixed hai, extension me floating mat set karna!
                      );
                    }
                    if (state is CompleteInspectionSignatureSuccess) {
                      AppLoader.dismiss();

                      showCommonSuccessDialog(
                        context,
                        title: "Report Submitted",
                        message:
                            state.completedInspectionSignatureResponse.message,
                        buttonText: "Go to Home",
                        onButtonPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(builder: (_) => HomeScreen()),
                          );
                        },
                      );
                    }
                  },
                  builder: (context, state) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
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
                            if (_signatureBase64 == null ||
                                _signatureOwnerBase64 == null) {
                              context.showSnackBar(
                                "Please put your signature first",
                              );
                              return;
                            }
                            _completeInspectionSignatureSubmission();
                          },
                          child: const Text(
                            "Submit",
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

  Widget _buildSignaturePreview() {
    return Container(
      height: 105,
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: Image.memory(base64Decode(_signatureBase64!), fit: BoxFit.contain),
    );
  }

  Widget _buildSignatureOwnerPreview() {
    return Container(
      height: 105,
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: Image.memory(
        base64Decode(_signatureOwnerBase64!),
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildSignaturePlaceholder() {
    return Container(
      height: 105,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: DottedBorder(
        borderType: BorderType.RRect,
        dashPattern: const [5, 3],
        radius: const Radius.circular(10),
        color: Colors.grey.shade400,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: const [
              Icon(
                Icons.camera_alt_outlined,
                size: 25,
                color: Color(0xFFBABABA),
              ),
              SizedBox(height: 9),
              Text(
                'Sign here to complete inspection',
                style: TextStyle(
                  fontSize: 12,
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF716F6F),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> showSignatureDialog(
  BuildContext context, {
  required Function(String base64Signature) onSave,
  VoidCallback? onCancel,
}) async {
  final SignatureController signatureController = SignatureController(
    penStrokeWidth: 3,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );

  await showDialog(
    context: context,
    barrierDismissible: false,
    builder:
        (ctx) => Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // --- Close Icon ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {
                        signatureController.dispose();
                        Navigator.of(ctx).pop();
                        onCancel?.call();
                      },
                      child: Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFF6F6F6),
                        ),
                        padding: const EdgeInsets.all(5),
                        child: const Icon(
                          Icons.close,
                          size: 18,
                          color: Color(0xFFC1C1C1),
                        ),
                      ),
                    ),
                  ],
                ),

                // --- Title ---
                const Text(
                  "Draw your signature below",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Manrope',
                  ),
                ),

                const SizedBox(height: 12),

                // --- Signature Area ---
                DottedBorder(
                  borderType: BorderType.RRect,
                  radius: const Radius.circular(14),
                  color: Colors.grey,
                  dashPattern: const [6, 4],
                  strokeWidth: 1.3,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Signature(
                      controller: signatureController,
                      height: 200,
                      backgroundColor: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // --- Clear Button ---
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => signatureController.clear(),
                    child: const Text(
                      "Clear",
                      style: TextStyle(
                        color: Color(0xFFE01818),
                        fontFamily: 'Manrope',
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 6),

                // --- Buttons ---
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          signatureController.dispose();
                          Navigator.of(ctx).pop();
                          onCancel?.call();
                        },
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                            color: Color(0xFFE01818),
                            width: 2,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            color: Color(0xFFE01818),
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Manrope',
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          if (signatureController.isEmpty) {
                            context.showSnackBar("Please put your signature first");
                            return;
                          }

                          final bytes = await signatureController.toPngBytes();
                          final base64Signature = base64Encode(bytes!);

                          signatureController.dispose();
                          Navigator.of(ctx).pop();
                          onSave(base64Signature);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE01818),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 13),
                        ),
                        child: const Text(
                          'Save',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            fontFamily: 'Manrope',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
  );
}
