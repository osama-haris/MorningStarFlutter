import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/subscription/getAllPackagesBloc.dart';
import 'package:morningstar/bloc/subscription/getAllPackagesListState.dart';
import 'package:morningstar/bloc/subscription/purchasesubscription/PurchaseSubscriptionBloc.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';
import 'package:morningstar/ui/Subscription/PaymentScreen.dart';

import '../../bloc/subscription/getAllPackagesListEvent.dart';
import '../../models/Package.dart';
import '../../network_config/dio/api_service.dart';
import '../../utils/AppLoader.dart';
import '../home/HomeScreen.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});
  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  int selectedPlan = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<getAllPackagesBloc>().add(getPackagesList());
      AppLoader.show();
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryRed = const Color(0xFFE01818);

    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F8),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: primaryRed,
        toolbarHeight: 0,
        automaticallyImplyLeading: false,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Color(0xFFE01818),
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.light,
        ),
      ),
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                width: double.infinity,
                color: primaryRed,
                child: Image.asset(
                  "assets/images/pngs/background_img.png",
                  height: 190,
                  fit: BoxFit.cover,
                ),
              ),
              // Skip text at RIGHT-TOP
              Positioned(
                right: 16,
                top: 16,
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => HomeScreen(),
                      ),
                    );
                  },
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      color: Colors.red,
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      decoration: TextDecoration.underline, // optional underline
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                SizedBox(height: 5),
                Text(
                  "Choose Your Subscription",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF182B4D),
                    fontFamily: 'Manrope',
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 7),
                Text(
                  "Choose a subscription that gives you full control and flexibility.",
                  style: TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 15.5,
                    color: Colors.black54,
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 19),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 18),
              child: MultiBlocListener(
                listeners: [
                  BlocListener<getAllPackagesBloc, getAllPackagesListState>(
                    listener: (context, state) {
                      if (state is getAllPackagesListStateLoading) {
                        AppLoader.show();
                      } else if (state is getAllPackagesListStateSuccess) {
                        AppLoader.dismiss();
                      } else if (state is getAllPackagesListStateFailure) {
                        AppLoader.dismiss();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Failed to load packages: ${state.error}")),
                        );
                      }
                    },
                  ),
                ],
                child: BlocConsumer<getAllPackagesBloc, getAllPackagesListState>(
                  listener: (context, state) {
                    if (state is getAllPackagesListStateLoading) {
                      AppLoader.show();
                    } else {
                      AppLoader.dismiss();
                    }
                    if (state is getAllPackagesListStateFailure) {
                      AppLoader.dismiss();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(state.error)),
                      );
                    }
                  },
                  builder: (context, state) {
                    if (state is getAllPackagesListStateSuccess) {
                      AppLoader.dismiss();
                      final List<Package> packages = state.data.data ?? [];

                      if (packages.isEmpty) {
                        return const Center(child: Text("No Packages found"));
                      }

                      return ListView.builder(
                        padding: const EdgeInsets.only(bottom: 60),
                        // bottom padding so last item not hidden under button
                        itemCount: packages.length,
                        itemBuilder: (context, index) {
                          final item = packages[index];

                          final iconAsset = item.type == "monthly"
                              ? "assets/images/pngs/standard_plan.png"
                              : "assets/images/pngs/premium_plan.png";
                          final priceSuffix = item.type == "monthly"
                              ? "/ Monthly" : "/ Yearly";
                          final planLabel = item.type == "monthly"
                              ? "STANDARD PLAN" : "PREMIUM PLAN";

                          return _PlanTile(
                            isSelected: selectedPlan == index,
                            onTap: () => setState(() => selectedPlan = index),
                            color: primaryRed,
                            label: planLabel,
                            borderColor: primaryRed,
                            iconAsset: iconAsset,
                            price: "\$${item.price}$priceSuffix",
                            description: "${item.duration} Plan: ${item.title}",
                          );
                        },
                      );
                    }
                    if (state is getAllPackagesListStateLoading) {
                      AppLoader.show();
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 20),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryRed,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
                elevation: 0,
              ),
              onPressed: () {
                final blocState = context.read<getAllPackagesBloc>().state;
                if (blocState is getAllPackagesListStateSuccess) {
                  final List<Package> packages = blocState.data.data ?? [];
                  final selectedPackage = packages[selectedPlan];

                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => BlocProvider(
                        create: (_) => PurchaseSubscriptionBloc(MainRepository(ApiService())),
                        child: PaymentScreen(package: selectedPackage),
                      ),
                    ),
                  );
                }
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
        ),
      ),
    );
  }
}
class _PlanTile extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;
  final Color color;
  final String label;
  final String iconAsset;
  final Color borderColor;
  final String price;
  final String description;
  final String? selectedBannerAsset;

  const _PlanTile({
    required this.isSelected,
    required this.onTap,
    required this.color,
    required this.label,
    required this.iconAsset,
    required this.borderColor,
    required this.price,
    required this.description,
    this.selectedBannerAsset,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8.0),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 230),
          decoration: BoxDecoration(
            color: isSelected ? color.withOpacity(0.07) : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isSelected ? color : borderColor.withOpacity(0.22),
              width: isSelected ? 2.1 : 1.1,
            ),
            boxShadow: [
              if (isSelected)
                BoxShadow(
                  color: color.withOpacity(0.18),
                  blurRadius: 24,
                  offset: const Offset(0, 6),
                )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: isSelected ? color : Colors.transparent,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                child: Row(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white : color.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Image.asset(
                          iconAsset,
                          width: 20,
                          height: 20,
                        ),
                      ),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Text(
                        label,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.3,
                          fontSize: 16,
                          color: isSelected ? Colors.white : color,
                          fontFamily: 'Manrope',
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected ? color : color.withOpacity(0.12),
                          width: 2,
                        ),
                      ),
                      padding: const EdgeInsets.all(2.5),
                      child: CircleAvatar(
                        radius: 8,
                        backgroundColor: isSelected ? color : Colors.transparent,
                        child: isSelected
                            ? const Icon(Icons.check, color: Colors.white, size: 12)
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontFamily: "Manrope",
                        fontSize: 25,
                        color: Color(0xFF182B4D),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(
                        fontWeight: FontWeight.w400,
                        fontFamily: "Manrope",
                        fontSize: 14.5,
                        color: Color(0xFF495069),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}