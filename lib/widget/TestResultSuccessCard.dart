import 'package:flutter/material.dart';

// class TestResultSuccessCard extends StatefulWidget {
//   final String title;
//   final String subTitle;
//   final String? alarmTime;
//   final String? flowPressure;
//   final void Function(String result, String alarmTime, String flowPressure, String? failDesc)? onChanged;
//
//   const TestResultSuccessCard({
//     Key? key,
//     required this.title,
//     required this.subTitle,
//     this.alarmTime,
//     this.flowPressure,
//     this.onChanged,
//   }) : super(key: key);
//
//   @override
//   State<TestResultSuccessCard> createState() => _TestResultSuccessCardState();
// }
//
// class _TestResultSuccessCardState extends State<TestResultSuccessCard> {
//   String _result = 'na'; // "pass", "fail", "na" (N/A default selected)
//   final TextEditingController _alarmTimeController = TextEditingController();
//   final TextEditingController _flowPressureController = TextEditingController();
//   final TextEditingController _failDescriptionController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     _alarmTimeController.text = widget.alarmTime ?? '';
//     _flowPressureController.text = widget.flowPressure ?? '';
//   }
//
//   @override
//   void dispose() {
//     _alarmTimeController.dispose();
//     _flowPressureController.dispose();
//     _failDescriptionController.dispose();
//     super.dispose();
//   }
//
//   void _selectResult(String value) {
//     setState(() {
//       _result = value;
//     });
//     widget.onChanged?.call(
//       _result,
//       _alarmTimeController.text,
//       _flowPressureController.text,
//       _failDescriptionController.text,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // --- Icon logic ---
//     IconData statusIcon;
//     Color statusIconColor;
//     if (_result == "pass") {
//       statusIcon = Icons.check_circle;
//       statusIconColor = const Color(0xFF3EC08D);
//     } else if (_result == "fail") {
//       statusIcon = Icons.cancel;
//       statusIconColor = const Color(0xFFD83A3A);
//     } else {
//       statusIcon = Icons.warning_amber_rounded;
//       statusIconColor = const Color(0xFFFFC72C);
//     }
//
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(
//         side: const BorderSide(color: Color(0xFFEEEEEE)),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       color: Colors.white,
//       margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 0),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 13),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // --- Title Row with dynamic icon
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Expanded(
//                   child: Text(
//                     widget.title,
//                     style: const TextStyle(
//                       fontWeight: FontWeight.w700,
//                       color: Color(0xFF182B4D),
//                       fontSize: 16,
//                       fontFamily: "Manrope",
//                     ),
//                   ),
//                 ),
//                 Icon(
//                   statusIcon,
//                   color: statusIconColor,
//                   size: 21,
//                 ),
//               ],
//             ),
//             const SizedBox(height: 3),
//             Text(
//               widget.subTitle,
//               style: const TextStyle(
//                 fontWeight: FontWeight.w400,
//                 fontSize: 14,
//                 color: Color(0xFF434343),
//                 fontFamily: "Manrope",
//               ),
//             ),
//             const SizedBox(height: 12),
//             // --- Buttons Row
//             Row(
//               children: [
//                 // PASS Button
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: () => _selectResult('pass'),
//                     child: AnimatedContainer(
//                       duration: const Duration(milliseconds: 150),
//                       height: 38,
//                       decoration: BoxDecoration(
//                         color: _result == 'pass'
//                             ? const Color(0xFFD6F5EA)
//                             : Colors.white,
//                         border: Border.all(
//                           color: _result == 'pass'
//                               ? const Color(0xFF7CD2AF)
//                               : const Color(0xFFE5E7EB),
//                         ),
//                         borderRadius: BorderRadius.circular(7),
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(
//                             Icons.check,
//                             color: _result == 'pass'
//                                 ? const Color(0xFF38B48B)
//                                 : Colors.black54,
//                             size: 21,
//                           ),
//                           const SizedBox(width: 6),
//                           Text(
//                             "Pass",
//                             style: TextStyle(
//                               fontFamily: "Manrope",
//                               fontWeight: FontWeight.w600,
//                               color: _result == 'pass'
//                                   ? const Color(0xFF38B48B)
//                                   : Colors.black87,
//                               fontSize: 15,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 // Fail Button
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: () => _selectResult('fail'),
//                     child: AnimatedContainer(
//                       duration: const Duration(milliseconds: 150),
//                       height: 38,
//                       decoration: BoxDecoration(
//                         color: _result == 'fail'
//                             ? const Color(0xFFFDE7E7)
//                             : Colors.white,
//                         border: Border.all(
//                           color: _result == 'fail'
//                               ? const Color(0xFFD83A3A)
//                               : const Color(0xFFE5E7EB),
//                         ),
//                         borderRadius: BorderRadius.circular(7),
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(
//                             Icons.close,
//                             color: _result == 'fail'
//                                 ? const Color(0xFFD83A3A)
//                                 : Colors.black54,
//                             size: 21,
//                           ),
//                           const SizedBox(width: 6),
//                           Text(
//                             "Fail",
//                             style: TextStyle(
//                               fontFamily: "Manrope",
//                               fontWeight: FontWeight.w600,
//                               color: _result == 'fail'
//                                   ? const Color(0xFFD83A3A)
//                                   : Colors.black87,
//                               fontSize: 15,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 // N/A Button
//                 SizedBox(
//                   width: 64,
//                   child: GestureDetector(
//                     onTap: () => _selectResult('na'),
//                     child: AnimatedContainer(
//                       duration: const Duration(milliseconds: 150),
//                       height: 38,
//                       decoration: BoxDecoration(
//                         color: _result == 'na'
//                             ? const Color(0xFFFFF9E2)
//                             : Colors.white,
//                         border: Border.all(
//                           color: _result == 'na'
//                               ? const Color(0xFFFFD75F)
//                               : const Color(0xFFE5E7EB),
//                         ),
//                         borderRadius: BorderRadius.circular(7),
//                       ),
//                       child: Center(
//                         child: Text(
//                           "N/A",
//                           style: TextStyle(
//                             fontFamily: 'Manrope',
//                             fontWeight: FontWeight.w600,
//                             color: _result == 'na'
//                                 ? const Color(0xFFFFA800)
//                                 : Colors.black87,
//                             fontSize: 15,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 15),
//             // --- Fields for Pass/Fail
//             if (_result == 'pass') ...[
//               Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Text(
//                           "Alarm Time (Seconds)",
//                           style: TextStyle(
//                             color: Color(0xFF757575),
//                             fontSize: 13,
//                             fontFamily: 'Manrope',
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         TextField(
//                           controller: _alarmTimeController,
//                           keyboardType: TextInputType.number,
//                           textAlign: TextAlign.center,
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontFamily: 'Manrope',
//                           ),
//                           decoration: InputDecoration(
//                             isDense: true,
//                             filled: true,
//                             fillColor: Colors.white,
//                             contentPadding:
//                             const EdgeInsets.symmetric(vertical: 12),
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(7),
//                               borderSide: const BorderSide(
//                                   color: Color(0xFFD3D3D3)),
//                             ),
//                             enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(7),
//                               borderSide: const BorderSide(
//                                   color: Color(0xFFD3D3D3)),
//                             ),
//                           ),
//                           onChanged: (_) {
//                             widget.onChanged?.call(
//                               _result,
//                               _alarmTimeController.text,
//                               _flowPressureController.text,
//                               _failDescriptionController.text,
//                             );
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Text(
//                           "Flow Pressure (PSI)",
//                           style: TextStyle(
//                             color: Color(0xFF757575),
//                             fontSize: 13,
//                             fontFamily: 'Manrope',
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         TextField(
//                           controller: _flowPressureController,
//                           keyboardType: TextInputType.number,
//                           textAlign: TextAlign.center,
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontFamily: 'Manrope',
//                           ),
//                           decoration: InputDecoration(
//                             isDense: true,
//                             filled: true,
//                             fillColor: Colors.white,
//                             contentPadding:
//                             const EdgeInsets.symmetric(vertical: 12),
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(7),
//                               borderSide: const BorderSide(
//                                   color: Color(0xFFD3D3D3)),
//                             ),
//                             enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(7),
//                               borderSide: const BorderSide(
//                                   color: Color(0xFFD3D3D3)),
//                             ),
//                           ),
//                           onChanged: (_) {
//                             widget.onChanged?.call(
//                               _result,
//                               _alarmTimeController.text,
//                               _flowPressureController.text,
//                               _failDescriptionController.text,
//                             );
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ] else if (_result == 'fail') ...[
//               TextField(
//                 controller: _failDescriptionController,
//                 minLines: 2,
//                 maxLines: 3,
//                 style: const TextStyle(
//                   fontFamily: 'Manrope',
//                   fontWeight: FontWeight.w400,
//                   fontSize: 16,
//                 ),
//                 decoration: InputDecoration(
//                   hintText: "Describe the test Failure...",
//                   hintStyle: const TextStyle(
//                     color: Color(0xFF182B4D),
//                     fontFamily: 'Manrope',
//                     fontWeight: FontWeight.w400,
//                   ),
//                   filled: true,
//                   fillColor: Colors.white,
//                   contentPadding: const EdgeInsets.symmetric(
//                       vertical: 12, horizontal: 14),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(7),
//                     borderSide: const BorderSide(color: Color(0xFFD3D3D3)),
//                   ),
//                   enabledBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(7),
//                     borderSide: const BorderSide(color: Color(0xFFD3D3D3)),
//                   ),
//                 ),
//                 onChanged: (_) {
//                   widget.onChanged?.call(
//                     _result,
//                     _alarmTimeController.text,
//                     _flowPressureController.text,
//                     _failDescriptionController.text,
//                   );
//                 },
//               ),
//             ]
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TestResultSuccessCard extends StatefulWidget {
  final String title;
  final String subTitle;
  final String? alarmTime;
  final String? flowPressure;
  final void Function(String result, String alarmTime, String flowPressure, String failDesc)? onChanged;

  const TestResultSuccessCard({
    Key? key,
    required this.title,
    required this.subTitle,
    this.alarmTime,
    this.flowPressure,
    this.onChanged,
  }) : super(key: key);

  @override
  State<TestResultSuccessCard> createState() => _TestResultSuccessCardState();
}

class _TestResultSuccessCardState extends State<TestResultSuccessCard> {
  String _result = 'na'; // "pass", "fail", "na" (N/A is default)
  final TextEditingController _alarmTimeController = TextEditingController();
  final TextEditingController _flowPressureController = TextEditingController();
  final TextEditingController _failDescriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _alarmTimeController.text = widget.alarmTime ?? '';
    _flowPressureController.text = widget.flowPressure ?? '';
  }

  @override
  void dispose() {
    _alarmTimeController.dispose();
    _flowPressureController.dispose();
    _failDescriptionController.dispose();
    super.dispose();
  }

  void _notifyParent() {
    widget.onChanged?.call(
      _result,
      _result == 'pass' ? _alarmTimeController.text : '',
      _result == 'pass' ? _flowPressureController.text : '',
      _result == 'fail' ? _failDescriptionController.text : '',
    );
  }

  void _selectResult(String value) {
    setState(() {
      _result = value;
      if (value == 'na') {
        _alarmTimeController.clear();
        _flowPressureController.clear();
        _failDescriptionController.clear();
      }
    });
    _notifyParent();
  }

  @override
  Widget build(BuildContext context) {
    // --- Icon logic ---
    IconData statusIcon;
    Color statusIconColor;
    if (_result == "pass") {
      statusIcon = Icons.check_circle;
      statusIconColor = const Color(0xFF3EC08D);
    } else if (_result == "fail") {
      statusIcon = Icons.cancel;
      statusIconColor = const Color(0xFFD83A3A);
    } else {
      statusIcon = Icons.warning_amber_rounded;
      statusIconColor = const Color(0xFFFFC72C);
    }

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Color(0xFFEEEEEE)),
        borderRadius: BorderRadius.circular(10),
      ),
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 0),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Title Row with dynamic icon
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF182B4D),
                      fontSize: 16,
                      fontFamily: "Manrope",
                    ),
                  ),
                ),
                Icon(
                  statusIcon,
                  color: statusIconColor,
                  size: 21,
                ),
              ],
            ),
            const SizedBox(height: 3),
            Text(
              widget.subTitle,
              style: const TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: Color(0xFF434343),
                fontFamily: "Manrope",
              ),
            ),
            const SizedBox(height: 12),

            // --- Buttons Row
            Row(
              children: [
                // PASS Button
                Expanded(
                  child: GestureDetector(
                    onTap: () => _selectResult('pass'),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      height: 38,
                      decoration: BoxDecoration(
                        color: _result == 'pass'
                            ? const Color(0xFFD6F5EA)
                            : Colors.white,
                        border: Border.all(
                          color: _result == 'pass'
                              ? const Color(0xFF7CD2AF)
                              : const Color(0xFFE5E7EB),
                        ),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.check,
                            color: _result == 'pass'
                                ? const Color(0xFF38B48B)
                                : Colors.black54,
                            size: 21,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Pass",
                            style: TextStyle(
                              fontFamily: "Manrope",
                              fontWeight: FontWeight.w600,
                              color: _result == 'pass'
                                  ? const Color(0xFF38B48B)
                                  : Colors.black87,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Fail Button
                Expanded(
                  child: GestureDetector(
                    onTap: () => _selectResult('fail'),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      height: 38,
                      decoration: BoxDecoration(
                        color: _result == 'fail'
                            ? const Color(0xFFFDE7E7)
                            : Colors.white,
                        border: Border.all(
                          color: _result == 'fail'
                              ? const Color(0xFFD83A3A)
                              : const Color(0xFFE5E7EB),
                        ),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.close,
                            color: _result == 'fail'
                                ? const Color(0xFFD83A3A)
                                : Colors.black54,
                            size: 21,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Fail",
                            style: TextStyle(
                              fontFamily: "Manrope",
                              fontWeight: FontWeight.w600,
                              color: _result == 'fail'
                                  ? const Color(0xFFD83A3A)
                                  : Colors.black87,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // N/A Button
                SizedBox(
                  width: 64,
                  child: GestureDetector(
                    onTap: () => _selectResult('na'),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      height: 38,
                      decoration: BoxDecoration(
                        color: _result == 'na'
                            ? const Color(0xFFFFF9E2)
                            : Colors.white,
                        border: Border.all(
                          color: _result == 'na'
                              ? const Color(0xFFFFD75F)
                              : const Color(0xFFE5E7EB),
                        ),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Center(
                        child: Text(
                          "N/A",
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontWeight: FontWeight.w600,
                            color: _result == 'na'
                                ? const Color(0xFFFFA800)
                                : Colors.black87,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            // --- Fields for Pass/Fail
            if (_result == 'pass') ...[
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Alarm Time (Seconds)",
                          style: TextStyle(
                            color: Color(0xFF757575),
                            fontSize: 13,
                            fontFamily: 'Manrope',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        TextField(
                          controller: _alarmTimeController,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          style: const TextStyle(
                            fontSize: 16,
                            fontFamily: 'Manrope',
                          ),
                          decoration: InputDecoration(
                            isDense: true,
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding:
                            const EdgeInsets.symmetric(vertical: 12),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: const BorderSide(
                                  color: Color(0xFFD3D3D3)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: const BorderSide(
                                  color: Color(0xFFD3D3D3)),
                            ),
                          ),
                          onChanged: (_) { _notifyParent(); },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Flow Pressure (PSI)",
                          style: TextStyle(
                            color: Color(0xFF757575),
                            fontSize: 13,
                            fontFamily: 'Manrope',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        TextField(
                          controller: _flowPressureController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            fontFamily: 'Manrope',
                          ),
                          decoration: InputDecoration(
                            isDense: true,
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding:
                            const EdgeInsets.symmetric(vertical: 12),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: const BorderSide(
                                  color: Color(0xFFD3D3D3)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(7),
                              borderSide: const BorderSide(
                                  color: Color(0xFFD3D3D3)),
                            ),
                          ),
                          onChanged: (_) { _notifyParent(); },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ] else if (_result == 'fail') ...[
              TextField(
                controller: _failDescriptionController,
                minLines: 2,
                maxLines: 3,
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
                decoration: InputDecoration(
                  hintText: "Describe the test Failure...",
                  hintStyle: const TextStyle(
                    color: Color(0xFF182B4D),
                    fontFamily: 'Manrope',
                    fontWeight: FontWeight.w400,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                      vertical: 12, horizontal: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(color: Color(0xFFD3D3D3)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: const BorderSide(color: Color(0xFFD3D3D3)),
                  ),
                ),
                onChanged: (_) { _notifyParent(); },
              ),
            ]
          ],
        ),
      ),
    );
  }
}