
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:morningstar/bloc/subscription/activesubscription/activeSubscriptionBloc.dart';
import 'package:morningstar/bloc/subscription/activesubscription/activeSubscriptionEvent.dart';
import 'package:morningstar/bloc/subscription/activesubscription/activeSubscriptionState.dart';
import 'package:morningstar/bloc/subscription/cancelSubscription/cancelSubscriptionState.dart.dart';
import 'package:morningstar/widget/showCancelSubscriptionDialog.dart';

import '../../bloc/subscription/cancelSubscription/cancelSubscriptionBloc.dart';
import '../../bloc/subscription/cancelSubscription/cancelSubscriptionEvent.dart';
import '../../bloc/subscription/getAllPackagesBloc.dart';
import '../../network_config/dio/api_service.dart';
import '../../network_config/repositories/main_repository.dart';
import 'SubscriptionScreen.dart';
import '../../utils/AppLoader.dart';
import '../../utils/extensions.dart';

class ActiveSubscriptionScreen extends StatefulWidget {
  const ActiveSubscriptionScreen({super.key});

  @override
  State<ActiveSubscriptionScreen> createState() =>
      _ActiveSubscriptionScreenState();
}

class _ActiveSubscriptionScreenState extends State<ActiveSubscriptionScreen> {
  late String subscriptionId = "";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<activeSubscriptionBloc>().add(getActiveSubscription());
      AppLoader.show();
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryRed = Theme.of(context).colorScheme.primary;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: primaryRed,
        elevation: 0,
        centerTitle: false,
        toolbarHeight: 10,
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
                        onTap: () => Navigator.of(context).pop(),
                        child: Image.asset(
                          "assets/images/pngs/btn_back.png",
                          width: 40,
                          height: 40,
                        ),
                      ),
                    ),
                    const Center(
                      child: Text(
                        "My Active Subscription",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF182B4D),
                          fontFamily: "Manrope",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              BlocConsumer<activeSubscriptionBloc, activeSubscriptionState>(
                listener: (context, state) {
                  if (state is activeSubscriptionStateFailure) {
                    AppLoader.dismiss();
                    context.showSnackBar(state.error);
                  }
                  if (state is activeSubscriptionStateSuccess) {
                    AppLoader.dismiss();
                  }
                },
                builder: (context, state) {
                  if (state is activeSubscriptionStateLoading) {
                    AppLoader.show();
                  }
                  if (state is activeSubscriptionStateSuccess) {
                    // Safe: Check for null before using .data!
                    final hasActiveSub = state.data.data != null;
                    if (!hasActiveSub) {
                      // --- NO SUBSCRIPTION UX ---
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.only(
                            top: 55,
                            left: 24,
                            right: 24,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                "You do not have any active subscription.",
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15,
                                  color: Colors.black54,
                                  fontFamily: "Manrope",
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 28),
                              SizedBox(
                                width: 180,
                                height: 46,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: primaryRed,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(13),
                                    ),
                                    elevation: 0,
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => BlocProvider(
                                          create: (_) => getAllPackagesBloc(
                                            MainRepository(ApiService()),
                                          ),
                                          child: SubscriptionScreen(),
                                        ),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    "View Plans",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                      fontFamily: 'Manrope',
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                            ],
                          ),
                        ),
                      );
                    }

                    final subData = state.data.data!;
                    subscriptionId = subData.id?.toString() ?? "";
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          ActiveSubscriptionCard(
                            title: subData.package?.title ?? "N/A",
                            price: subData.price ?? "N/A",
                            durations: subData.package?.durationInDays ?? 0,
                            type: subData.type ?? "N/A",
                            status: subData.status ?? "N/A",
                            purchaseDate: formatDate(subData.purchaseDate),
                            expiryDate: formatDate(subData.expiresAt),
                            primaryRed: primaryRed,
                          ),
                          const SizedBox(height: 18),
                          if (subData.cancellationDate == null)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 15.0),
                              child: SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: BlocConsumer<
                                    cancelSubscriptionBloc,
                                    cancelSubscriptionState
                                >(
                                  listener: (context, state) {
                                    if (state is cancelSubscriptionFailure) {
                                      context.showSnackBar(state.error);
                                      AppLoader.dismiss();
                                    }
                                    if (state is cancelSubscriptionSuccess) {
                                      context.showSnackBar(state.data.message, isSuccess: true);
                                      AppLoader.dismiss();
                                      Navigator.of(context).pop(); // Go back after successful cancellation
                                    }
                                    if (state is cancelSubscriptionLoading) {
                                      AppLoader.show();
                                    }
                                  },
                                  builder: (context, state) {
                                    return ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: primaryRed,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(13),
                                        ),
                                        elevation: 0,
                                      ),
                                      onPressed: () {
                                        showCancelSubscriptionDialog(
                                          context,
                                          onProceed: () {
                                            context
                                                .read<cancelSubscriptionBloc>()
                                                .add(
                                              cancelSubscriptionEventRequest(
                                                id: subscriptionId,
                                              ),
                                            );
                                          },
                                        );
                                      },
                                      child:  Text(
                                        "Cancel Subscription",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white,
                                          fontFamily: 'Manrope',
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox();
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

class ActiveSubscriptionCard extends StatelessWidget {
  final String title;
  final String price;
  final int durations;
  final String type;
  final String purchaseDate;
  final String expiryDate;
  final String status;
  final Color primaryRed;

  const ActiveSubscriptionCard({
    Key? key,
    required this.title,
    required this.price,
    required this.durations,
    required this.type,
    required this.purchaseDate,
    required this.expiryDate,
    required this.status,
    this.primaryRed = const Color(0xFFE01818),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 14, top: 34),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFFE0DDDD), width: 1.3),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(0),
                topRight: Radius.circular(16),
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.07),
                  blurRadius: 12,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            padding: const EdgeInsets.fromLTRB(22, 24, 22, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _InfoRow(label: "Plan", value: title),
                const SizedBox(height: 8),
                _InfoRow(label: "Price", value: "\$$price"),
                const SizedBox(height: 8),
                _InfoRow(label: "Duration", value: "$durations days"),
                const SizedBox(height: 8),
                _InfoRow(
                  label: "Type",
                  value: type.isNotEmpty ? type[0].toUpperCase() + type.substring(1) : "N/A",
                ),
                const SizedBox(height: 8),
                _InfoRow(label: "Purchase Date", value: purchaseDate),
                const SizedBox(height: 8),
                _InfoRow(label: "Expiry Date", value: expiryDate),
                const SizedBox(height: 8),
                _InfoRow(label: "Status", value: status),
              ],
            ),
          ),
          Positioned(
            left: 0,
            top: -33,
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
                    color: Colors.red.withOpacity(0.13),
                    blurRadius: 2,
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
                    fontSize: 15.5,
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

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 130,
          child: Text(
            "$label:",
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15.4,
              color: Color(0xFF495069),
              fontFamily: 'Manrope',
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 15.2,
              color: Color(0xFF19263B),
              fontFamily: 'Manrope',
            ),
          ),
        ),
      ],
    );
  }
}

String formatDate(DateTime? dt) {
  if (dt == null) return '';
  return DateFormat('dd/MM/yyyy hh:mm:ss a').format(dt.toLocal());
}