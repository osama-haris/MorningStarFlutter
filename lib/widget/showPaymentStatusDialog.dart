import 'package:flutter/material.dart';
import 'package:morningstar/ui/home/HomeScreen.dart';

Future<void> showPaymentStatusDialog(
  BuildContext context, {
  required bool isSuccess,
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
              padding: const EdgeInsets.fromLTRB(8, 60, 18, 12),
              child: SizedBox(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      isSuccess ? "Payment Successful!" : "Payment Failed",
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                        color: isSuccess ? primaryRed : const Color(0xFFD71C20),
                        fontFamily: 'Manrope',
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      isSuccess
                          ? "Your payment has been processed successfully."
                          : "Your payment could not be processed.\nPlease try again.",
                      style: const TextStyle(
                        color: Color(0xFF232D3E),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Manrope',
                        height: 1.42,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isSuccess
                              ? primaryRed
                              : const Color(0xFFD71C20),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9),
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (_) =>  HomeScreen(),
                            ),
                          );
                          // Navigator.of(context).pop();
                          onProceed?.call();
                        },
                        child: const Text(
                          "Close",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Manrope',
                          ),
                        ),
                      ),
                    ),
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
                      isSuccess
                          ? 'assets/images/pngs/success.png'
                          : 'assets/images/pngs/failed.png',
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
