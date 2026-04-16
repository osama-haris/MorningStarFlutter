import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

import '../../bloc/inspection/getInspectionListBloc.dart';
import '../../bloc/subscription/purchasesubscription/PurchaseSubscriptionBloc.dart';
import '../../bloc/subscription/purchasesubscription/PurchaseSubscriptionEvent.dart';
import '../../bloc/subscription/purchasesubscription/PurchaseSubscriptionState.dart';
import '../../models/Package.dart';
import '../../network_config/dio/api_service.dart';
import '../../network_config/repositories/main_repository.dart';
import '../../utils/AppLoader.dart';
import '../../utils/extensions.dart';
import '../../utils/user_data_prefs.dart';
import '../../widget/showConfirmPaymentDialog.dart';
import '../../widget/showPaymentStatusDialog.dart';
import '../home/HomeScreen.dart';
import 'SubscriptionScreen.dart';

class PaymentScreen extends StatefulWidget {
  final Package package;

  const PaymentScreen({super.key, required this.package});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int _selectedPayment = 0;
  String fullName = "";
  String email = "";

  CardFieldInputDetails? _card;
  final List<_PaymentMethod> payMethods = [
    _PaymentMethod(
      label: "Credit/Debit Card",
      asset: "assets/images/pngs/credit_card.png",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadUser(); // Add this line!
  }

  void _loadUser() async {
    final authData = await UserPrefsHelper.getAuthData();
    if (authData != null && mounted) {
      setState(() {
        fullName = authData.data?.fullName ?? "";
        email = authData.data?.email ?? "";
      });
    }
  }

  Future<void> createPaymentMethod() async {
    if (_card == null || !_card!.complete) {
      context.showSnackBar("Please complete the card details.");
      print("Card not complete");
      return;
    }

    try {
      final paymentMethod = await Stripe.instance.createPaymentMethod(
        params: PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(
            billingDetails: BillingDetails(
              name: fullName.isNotEmpty ? fullName : "N/A", // Fallback name
              email: email.isNotEmpty ? email : "N/A", // Fallback email
            ),
          ),
        ),
      );

      // 👇 API Hit
      await hitPurchaseApi(paymentMethod.id);
    } catch (e) {
      print("Error: $e");
    }
  }

  Future<void> hitPurchaseApi(String? paymentMethodId) async {
    context.read<PurchaseSubscriptionBloc>().add(
      purchaseSubscriptionRequest(
        packageID: widget.package.id,
        payment_methodID:
            paymentMethodId, // Replace with actual PM ID from Stripe
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryRed = const Color(0xFFE01818);
    final package = widget.package;
    final planTitle = package.title;
    final price = package.price.toString();

    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F8),
      appBar: AppBar(
        backgroundColor: primaryRed,
        elevation: 0,
        centerTitle: true,
        toolbarHeight: 0,
        automaticallyImplyLeading: false,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Color(0xFFE01818),
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.light,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back & title
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 22, 1, 6),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop();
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
                        "Subscription Payment",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF182B4D),
                          fontFamily: "Manrope",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              YourSubscriptionCard(
                planTitle: planTitle,
                price: price,
                type: package.type ?? "",
                duration:
                    package.durationInDays != null
                        ? "${package.durationInDays} days"
                        : "N/A",
                primaryRed: primaryRed,
              ),
              const SizedBox(height: 18),

              // ---- ONLY STRIPE GRID ----
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.builder(
                  shrinkWrap: true,
                  itemCount: payMethods.length,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 2.2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemBuilder: (ctx, idx) {
                    final selected = _selectedPayment == idx;
                    // yahan sirf stripe hi hai
                    return GestureDetector(
                      onTap: () async {
                        setState(() => _selectedPayment = idx);
                        // await initStripe();
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 140),
                        decoration: BoxDecoration(
                          color:
                              selected ? const Color(0xFFFCE6E7) : Colors.white,
                          border: Border.all(
                            color:
                                selected ? primaryRed : const Color(0xFFE0DDDD),
                            width: selected ? 1.9 : 1.2,
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                payMethods[idx].asset != null
                                    ? Image.asset(
                                      payMethods[idx].asset!,
                                      width: 26,
                                      height: 26,
                                      fit: BoxFit.contain,
                                    )
                                    : Icon(
                                      payMethods[idx].icon,
                                      color:
                                          selected
                                              ? primaryRed
                                              : Colors.black54,
                                      size: 26,
                                    ),
                                Container(
                                  width: 18,
                                  height: 18,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color:
                                          selected
                                              ? primaryRed
                                              : Colors.black26,
                                      width: 2,
                                    ),
                                    color:
                                        selected
                                            ? Colors.white
                                            : Colors.transparent,
                                  ),
                                  child:
                                      selected
                                          ? Center(
                                            child: Container(
                                              width: 8.5,
                                              height: 8.5,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: primaryRed,
                                              ),
                                            ),
                                          )
                                          : null,
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              payMethods[idx].label,
                              style: TextStyle(
                                fontSize: 14.9,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Manrope',
                                color:
                                    selected
                                        ? primaryRed
                                        : const Color(0xFF232D3E),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 18),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: CardField(
                  onCardChanged: (card) {
                    setState(() {
                      _card = card;
                    });
                  },
                  style: TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: MediaQuery.of(context).size.width * 0.04,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              BlocConsumer<PurchaseSubscriptionBloc, PurchaseSubscriptionState>(
                listener: (context, state) {
                  if (state is PurchaseSubscriptionSuccess) {
                    AppLoader.dismiss();
                    context.showSnackBar(state.message, isSuccess: true);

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
                  } else if (state is PurchaseSubscriptionFailure) {
                    AppLoader.dismiss();
                    context.showSnackBar(state.error);
                  } else if (state is PurchaseSubscriptionLoading) {
                    AppLoader.show();
                  }
                },
                builder: (context, state) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryRed,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () {
                          createPaymentMethod();
                        },
                        child: const Text(
                          "Continue",
                          style: TextStyle(
                            fontSize: 17.5,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                            fontFamily: 'Manrope',
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaymentMethod {
  final String label;
  final IconData? icon;
  final String? asset;

  const _PaymentMethod({required this.label, this.icon, this.asset});
}

class YourSubscriptionCard extends StatelessWidget {
  final String planTitle;
  final String price;
  final String type;
  final String duration;
  final Color primaryRed;

  const YourSubscriptionCard({
    Key? key,
    required this.planTitle,
    required this.price,
    required this.type,
    required this.duration,
    this.primaryRed = const Color(0xFFE01818),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 14, top: 18),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFFE0DDDD), width: 1.3),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(5),
                topRight: Radius.circular(10),
                bottomRight: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.fromLTRB(20, 24, 22, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _InfoRow(label: "Plan", value: planTitle),
                const SizedBox(height: 7),
                _InfoRow(label: "Price", value: price),
                const SizedBox(height: 7),
                _InfoRow(
                  label: "Type",
                  value: type[0].toUpperCase() + type.substring(1),
                ),
                const SizedBox(height: 7),
                _InfoRow(label: "Duration", value: duration),
              ],
            ),
          ),
          Positioned(
            left: 0,
            top: -32,
            child: Container(
              height: 34,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              decoration: BoxDecoration(
                color: primaryRed,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(13),
                  topRight: Radius.circular(13),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.red.withOpacity(0.12),
                    blurRadius: 1,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  "Your Subscription",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 15.7,
                    fontFamily: 'Manrope',
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Row(
      children: [
        SizedBox(
          width: screenWidth * 0.35,
          child: Text(
            "$label:",
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: screenWidth * 0.038,
              color: Color(0xFF495069),
              fontFamily: 'Manrope',
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: screenWidth * 0.037,
              color: Color(0xFF19263B),
              fontFamily: 'Manrope',
            ),
          ),
        ),
      ],
    );
  }
}
