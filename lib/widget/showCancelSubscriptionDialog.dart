import 'package:flutter/material.dart';

Future<void> showCancelSubscriptionDialog(
    BuildContext context, {
      VoidCallback? onProceed,
    }) {
  final Color primaryRed = const Color(0xFFE01818);

  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (ctx) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        backgroundColor: Colors.white,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 30, 18, 12), // decreased bottom padding from 28 → 12
              child: SizedBox(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Subscription Cancellation",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF232D3E),
                        fontFamily: 'Manrope',
                      ),
                    ),
                    const Text(
                      "Are you sure you want to cancel your subscription?",
                      style: TextStyle(
                        color: Color(0xFF232D3E),
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Manrope',
                        height: 1.42,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 40,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFF1F1F1),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(9),
                                ),
                              ),
                              onPressed: () => Navigator.of(context).pop(),
                              child: const Text(
                                "Cancel",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF232D3E),
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Manrope',
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 13),
                        Expanded(
                          child: SizedBox(
                            height: 40,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFE01818),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(9),
                                ),
                              ),
                              onPressed: () {
                                Navigator.of(context).pop();
                                onProceed?.call();
                              },
                              child: const Text(
                                "Yes, Proceed",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Manrope',
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    // << No extra SizedBox here, to keep after-button margin tight >>
                  ],
                ),
              ),
            ),
            // Top round icon
            Positioned(
              top: -34,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  height: 68,
                  width: 68,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset(
                      'assets/images/pngs/wallet.png',
                      width: 34,
                      height: 34,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}
