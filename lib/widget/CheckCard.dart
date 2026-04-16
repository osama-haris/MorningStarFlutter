import 'package:flutter/material.dart';

class CheckCard extends StatefulWidget {
  final String title;
  final String subTitle;
  final void Function(bool isPass)? onResult;

  const CheckCard({
    Key? key,
    required this.title,
    required this.subTitle,
    this.onResult,
  }) : super(key: key);

  @override
  State<CheckCard> createState() => _CheckCardState();
}

class _CheckCardState extends State<CheckCard> {
  bool? result; // null = none, true = Pass, false = Fail

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.black12),
        borderRadius: BorderRadius.circular(9),
      ),
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 0),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: Colors.black,
                fontSize: 14,
                fontFamily: "Manrope",
              ),
            ),
            const SizedBox(height: 2),
            Text(
              widget.subTitle,
              style: const TextStyle(
                fontWeight: FontWeight.w300,
                fontSize: 14,
                color: Colors.black54,
                fontFamily: "Manrope",
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() => result = true);
                      widget.onResult?.call(true);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      height: 40,
                      decoration: BoxDecoration(
                        color: result == true
                            ? const Color(0xFFD6F5EA)
                            : Colors.white,
                        border: Border.all(
                          color: result == true
                              ? const Color(0xFF7CD2AF)
                              : const Color(0xFFE5E7EB),
                        ),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check,
                              color: result == true
                                  ? const Color(0xFF38B48B)
                                  : Colors.black54,
                              size: 22),
                          const SizedBox(width: 6),
                          Text(
                            "Pass",
                            style: TextStyle(
                              fontFamily: "Manrope",
                              fontWeight: FontWeight.w600,
                              color: result == true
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
                    onTap: () {
                      setState(() => result = false);
                      widget.onResult?.call(false);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      height: 40,
                      decoration: BoxDecoration(
                        color: result == false
                            ?  Colors.red.shade50
                            : Colors.white,
                        border: Border.all(
                          color: result == false
                              ? const Color(0xFFBCBCBC)
                              : const Color(0xFFE5E7EB),
                        ),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          Icon(Icons.close,
                              color: result == false
                                  ? Colors.red.shade700
                                  : Colors.black54,
                              size: 22),
                          const SizedBox(width: 6),
                          Text(
                            "Fail",
                            style: TextStyle(
                              fontFamily: "Manrope",
                              fontWeight: FontWeight.w600,
                              color: result == false
                                  ? Colors.red
                                  : Colors.black87,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}