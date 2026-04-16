import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/ui/home/NotificationScreen.dart';
import 'package:morningstar/ui/inspection/InspectionDetailScreen.dart';
import 'package:morningstar/ui/myapplications/MyApplications.dart'
    hide formatDate, formatTime;
import 'package:morningstar/utils/AppLoader.dart';
import 'package:morningstar/utils/extensions.dart';
import '../../bloc/applications/getApplicationsListBloc.dart';
import '../../bloc/completeInspectionsSignature/CompleteInspectionSignatureBloc.dart';
import '../../bloc/createdInspection/CreatedInspectionDetailBloc.dart';
import '../../bloc/inspection/getInspectionListBloc.dart';
import '../../bloc/inspectionDetail/InspectionDetailBloc.dart';
import '../../bloc/inspectionRequest/InspectionRequestedBloc.dart';
import '../../bloc/inspectionRequest/InspectionRequestedEvent.dart';
import '../../bloc/inspectionRequest/InspectionRequestedState.dart';
import '../../bloc/logout/logout_bloc.dart';
import '../../bloc/startInspection/StartInspectionBloc.dart';
import '../../models/InspectionRequest.dart';
import '../../network_config/dio/api_service.dart';
import '../../network_config/repositories/auth_repository.dart';
import '../../network_config/repositories/main_repository.dart';
import '../../utils/user_data_prefs.dart';
import '../../widget/InspectionRequestCardDialog.dart';
import '../inspection/InspectionScreen.dart';
import '../inspection/InspectionSummaryScreen.dart';
import '../setting/SettingScreen.dart';
import '../../bloc/inspection/getInspectionListEvent.dart';
import '../../bloc/inspection/getInspectionListState.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  late final List<Widget> _pages;

  DateTime? lastPressed;

  @override
  void initState() {
    super.initState();

    _pages = [
      MultiBlocProvider(
        providers: [
          BlocProvider<getInspectionListBloc>(
            create: (_) => getInspectionListBloc(MainRepository(ApiService())),
          ),
          BlocProvider<InspectionRequestedBloc>(
            create:
                (_) => InspectionRequestedBloc(MainRepository(ApiService())),
          ),
        ],
        child: _HomeMainPage(),
      ),

      // Inspections
      MultiBlocProvider(
        providers: [
          BlocProvider<getInspectionListBloc>(
            create: (_) => getInspectionListBloc(MainRepository(ApiService())),
          ),
          BlocProvider<InspectionRequestedBloc>(
            create:
                (_) => InspectionRequestedBloc(MainRepository(ApiService())),
          ),
        ],
        child: InspectionsScreen(),
      ),

      // Applications
      MultiBlocProvider(
        providers: [
          BlocProvider<getApplicationsListBloc>(
            create:
                (_) => getApplicationsListBloc(MainRepository(ApiService())),
          ),
          BlocProvider<getInspectionListBloc>(
            create: (_) => getInspectionListBloc(MainRepository(ApiService())),
          ),
        ],
        child: MyApplications(),
      ),

      // Settings
      BlocProvider(
        create: (_) => LogoutBloc(AuthRepository(ApiService())),
        child: SettingsScreen(),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryRed = const Color(0xFFE01818);

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        final now = DateTime.now();

        if (lastPressed == null ||
            now.difference(lastPressed!) > const Duration(seconds: 2)) {
          lastPressed = now;

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Press back again to exit")),
          );
        } else {
          exit(0); // clean exit
        }
      },
      child: Scaffold(
        backgroundColor: primaryRed,
        appBar: AppBar(
          backgroundColor: primaryRed,
          elevation: 0,
          centerTitle: true,
          toolbarHeight: 10,
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Color(0xFFE01818),
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.light,
          ),
        ),
        body: _pages[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: const Color(0xFF171A23),
          currentIndex: _currentIndex,
          elevation: 18,
          onTap: (i) => setState(() => _currentIndex = i),
          showSelectedLabels: true,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: primaryRed,
          unselectedItemColor: Colors.white.withOpacity(0.65),
          selectedLabelStyle: const TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: const TextStyle(fontFamily: 'Manrope'),
          items: [
            BottomNavigationBarItem(
              icon: _NavIcon(
                asset: "assets/images/pngs/home.png",
                active: _currentIndex == 0,
              ),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: _NavIcon(
                asset: "assets/images/pngs/explore.png",
                active: _currentIndex == 1,
              ),
              label: "Inspections",
            ),
            BottomNavigationBarItem(
              icon: _NavIcon(
                asset: "assets/images/pngs/explore.png",
                active: _currentIndex == 2,
              ),
              label: "Applications",
            ),
            BottomNavigationBarItem(
              icon: _NavIcon(
                asset: "assets/images/pngs/fill_profile.png",
                active: _currentIndex == 3,
              ),
              label: "Settings",
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeMainPage extends StatefulWidget {
  const _HomeMainPage({super.key});

  @override
  State<_HomeMainPage> createState() => _HomeMainPageState();
}

class _HomeMainPageState extends State<_HomeMainPage> {
  String fullName = "";
  String? profileImage;
  String? accountType;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadUser();
    BlocProvider.of<getInspectionListBloc>(
      context,
      listen: false,
    ).add(getInspectionList());
  }

  void _loadUser() async {
    final authData = await UserPrefsHelper.getAuthData();
    if (authData != null && mounted) {
      setState(() {
        fullName = authData.data?.fullName ?? "";
        profileImage = authData.data?.picture ?? "";
        accountType = authData.data?.accountType ?? "";
      });
    }
  }

  Widget _buildProfileImage() {
    if (profileImage == null || profileImage!.isEmpty) {
      return Image.asset(
        "assets/images/pngs/user_pic.png",
        width: 48,
        height: 48,
        fit: BoxFit.cover,
      );
    }

    String imageUrl;

    if (accountType == "Google") {
      imageUrl = profileImage!; // Google se direct URL
    } else if (accountType == "Email") {
      imageUrl = "https://api-morningstar.logecs.com$profileImage";
    } else {
      return Image.asset(
        "assets/images/pngs/user_pic.png",
        width: 48,
        height: 48,
        fit: BoxFit.cover,
      );
    }

    return Image.network(
      imageUrl,
      width: 48,
      height: 48,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Image.asset(
          "assets/images/pngs/user_pic.png",
          width: 48,
          height: 48,
          fit: BoxFit.cover,
        );
      },
    );
  }

  @override
  void setState(VoidCallback fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  Future<void> _refreshInspections(BuildContext context) async {
    print("🔄 PULL TO REFRESH TRIGGERED");

    BlocProvider.of<getInspectionListBloc>(
      context,
      listen: false,
    ).add(getInspectionList());

    await Future.delayed(Duration(seconds: 1));

    print("✅ REFRESH API CALLED");
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryRed = const Color(0xFFE01818);

    return SafeArea(
      child: RefreshIndicator(

        onRefresh: () => _refreshInspections(context),

        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(color: primaryRed),
              padding: const EdgeInsets.fromLTRB(20, 25, 20, 18),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: _buildProfileImage(),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Welcome",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                fontFamily: "Manrope",
                              ),
                            ),
                            Text(
                              fullName.isNotEmpty ? fullName : "",
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 19,
                                letterSpacing: .1,
                                fontFamily: "Manrope",
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (_) => const NotificationScreen(),
                            ),
                          );
                        },
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Image.asset(
                                "assets/images/pngs/notification1.png",
                                width: 30,
                                height: 30,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Dashboard grid will be below
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(32),
                    topLeft: Radius.circular(32),
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(20, 25, 20, 0),
                child: Column(
                  children: [
                    BlocBuilder<getInspectionListBloc, getInspectionListState>(
                      builder: (context, state) {
                        if (state is getInspectionListStateLoading) {
                          AppLoader.show();
                        }
                        if (state is getApplicationsListNetworkError) {
                          AppLoader.dismiss();
                          context.showSnackBar(state.error);
                          showDialog(
                            context: context,
                            builder:
                                (_) => AlertDialog(
                                  title: Text("No Internet"),
                                  content: Text(
                                    "Please check your internet connection.",
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed:
                                          () => Navigator.of(context).pop(),
                                      child: Text("OK"),
                                    ),
                                  ],
                                ),
                          );
                        } else if (state is getInspectionListStateSuccess) {
                          AppLoader.dismiss();

                          int total = state.data.totalInspection;
                          int closed = state.data.closeInspection;
                          int open = state.data.openInspection;
                          int scheduled = state.data.upcomingInspection;

                          return _DashboardGridDynamic(
                            total: total,
                            closed: closed,
                            open: open,
                            scheduled: scheduled,
                          );
                        } else if (state is getInspectionListStateFailure) {}
                        return const SizedBox(height: 120);
                      },
                    ),
                    SizedBox(height: 22),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              "Recent Inspections",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF182B4D),
                                fontFamily: 'Manrope',
                              ),
                            ),
                          ),
                          // View All etc as needed...
                        ],
                      ),
                    ),
                    SizedBox(height: 12),
                    Expanded(
                      child: MultiBlocListener(
                        listeners: [
                          BlocListener<
                            InspectionRequestedBloc,
                            InspectionRequestedState
                          >(
                            listener: (context, state) {
                              if (state is InspectionRequestedLoading) {
                                AppLoader.show();
                                return;
                              } else {
                                AppLoader.dismiss();
                              }

                              if (state is InspectionRequestedSuccess) {
                                context.showSnackBar(
                                  state.data!.message,
                                  isSuccess: true,
                                );
                                // _refreshInspections(context);
                                AppLoader.dismiss();
                              }

                              if (state is InspectionRequestedFailure) {
                                context.showSnackBar(state.error);
                              }
                            },
                          ),
                        ],
                        child: BlocConsumer<
                          getInspectionListBloc,
                          getInspectionListState
                        >(
                          listener: (context, state) {
                            if (state is getInspectionListStateLoading) {
                              AppLoader.show();
                            } else {
                              AppLoader.dismiss();
                            }

                            if (state is getApplicationsListNetworkError) {
                              AppLoader.dismiss();
                              context.showSnackBar(state.error);
                              showDialog(
                                context: context,
                                builder:
                                    (_) => AlertDialog(
                                      title: Text("No Internet"),
                                      content: Text(
                                        "Please check your internet connection.",
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed:
                                              () => Navigator.of(context).pop(),
                                          child: Text("OK"),
                                        ),
                                      ],
                                    ),
                              );
                            }
                            if (state is getInspectionListStateFailure) {
                              context.showSnackBar(state.error);
                            }
                          },
                          builder: (context, state) {
                            if (state is getInspectionListStateLoading) {
                              AppLoader.show();
                            } else if (state is getInspectionListStateSuccess) {
                              AppLoader.dismiss();

                              final items = state.data.data.take(4).toList();

                              if (items.isEmpty) {
                                return ListView(
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  children: const [
                                    SizedBox(height: 50),
                                    Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.search_off,
                                            color: Colors.grey,
                                            size: 54,
                                          ),
                                          Text(
                                            "No inspections found",
                                            style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black54,
                                              fontFamily: 'Manrope',
                                            ),
                                          ),
                                          SizedBox(height: 8),
                                          Text(
                                            "You have not created any inspection yet.",
                                            style: TextStyle(
                                              fontSize: 15,
                                              color: Colors.black38,
                                              fontWeight: FontWeight.w400,
                                              fontFamily: 'Manrope',
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              }
                              // if (items.isEmpty) {
                              //   return Center(
                              //     child: Column(
                              //       mainAxisSize: MainAxisSize.min,
                              //       children: const [
                              //         Icon(
                              //           Icons.search_off,
                              //           color: Colors.grey,
                              //           size: 54,
                              //         ),
                              //         SizedBox(height: 16),
                              //         Text(
                              //           "No inspections found",
                              //           style: TextStyle(
                              //             fontSize: 20,
                              //             fontWeight: FontWeight.w600,
                              //             color: Colors.black54,
                              //             fontFamily: 'Manrope',
                              //           ),
                              //         ),
                              //         SizedBox(height: 8),
                              //         Text(
                              //           "You have not created any inspection yet.",
                              //           style: TextStyle(
                              //             fontSize: 15,
                              //             color: Colors.black38,
                              //             fontWeight: FontWeight.w400,
                              //             fontFamily: 'Manrope',
                              //           ),
                              //           textAlign: TextAlign.center,
                              //         ),
                              //       ],
                              //     ),
                              //   );
                              // }
                              return SingleChildScrollView(
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: RecentInspectionListDynamic(
                                    data: items,
                                  ),
                                ),
                              );
                            }
                            return const SizedBox();
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardGridDynamic extends StatelessWidget {
  final int total, closed, open, scheduled;

  const _DashboardGridDynamic({
    required this.total,
    required this.closed,
    required this.open,
    required this.scheduled,
  });

  @override
  Widget build(BuildContext context) {
    final Color primaryRed = const Color(0xFFE01818);
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.18,
      children: [
        _DashboardItem(
          asset: 'assets/images/pngs/total_inspection.png',
          value: "$total",
          label: "Total Inspection",
          valueStyle: TextStyle(
            fontFamily: 'assets/fonts/Manrope/Manrope-Bold.ttf',
            fontSize: 20,
            fontWeight: FontWeight.w400,
            color: primaryRed,
          ),
          labelStyle: TextStyle(
            fontFamily: 'assets/fonts/Manrope/Manrope-Regular.ttf',
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Colors.black,
          ),
          borderColor: primaryRed,
        ),
        _DashboardItem(
          asset: 'assets/images/pngs/closed_inspection.png',
          value: "$closed",
          label: "Closed Inspection",
          valueStyle: TextStyle(
            fontFamily: 'assets/fonts/Manrope/Manrope-Bold.ttf',
            fontSize: 20,
            fontWeight: FontWeight.w400,
            color: primaryRed,
          ),
          labelStyle: TextStyle(
            fontFamily: 'assets/fonts/Manrope/Manrope-Regular.ttf',
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Colors.black,
          ),
          borderColor: primaryRed,
        ),
        _DashboardItem(
          asset: 'assets/images/pngs/open_inspection.png',
          value: "$open",
          label: "Open Inspection",
          valueStyle: TextStyle(
            fontFamily: 'assets/fonts/Manrope/Manrope-Bold.ttf',
            fontSize: 20,
            fontWeight: FontWeight.w400,
            color: primaryRed,
          ),
          labelStyle: TextStyle(
            fontFamily: 'assets/fonts/Manrope/Manrope-Regular.ttf',
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Colors.black,
          ),
          borderColor: primaryRed,
        ),
        _DashboardItem(
          asset: 'assets/images/pngs/schedule_inspection.png',
          value: "$scheduled",
          label: "Scheduled Inspections",
          valueStyle: TextStyle(
            fontFamily: 'assets/fonts/Manrope/Manrope-Bold.ttf',
            fontSize: 20,
            fontWeight: FontWeight.w400,
            color: primaryRed,
          ),
          labelStyle: TextStyle(
            fontFamily: 'assets/fonts/Manrope/Manrope-Regular.ttf',
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Colors.black,
          ),
          borderColor: primaryRed,
        ),
      ],
    );
  }
}

class RecentInspectionListDynamic extends StatelessWidget {
  // final List inspections;
  final List<InspectionRequest> data;

  const RecentInspectionListDynamic({required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const Text("No inspections found.");
    }
    return ListView.separated(
      itemCount: data.length,
      shrinkWrap: true,
      physics: const AlwaysScrollableScrollPhysics(),
      separatorBuilder: (c, i) => const SizedBox(height: 5),
      itemBuilder: (ctx, i) {
        final itm = data[i];
        return InkWell(
          onTap: () {
            if (itm.assignmentStatus == "pending") {
              context.showSnackBar(
                "Your request for this Inspection is still pending, please wait for admin approval",
                isSuccess: false,
              );
              return;
            } else if (itm.assignmentStatus == "completed") {
              context.showSnackBar(
                "Inspection already completed",
                isSuccess: true,
              );
              return;
            } else if (itm.assignmentStatus == "apply_now") {
              showDialog(
                context: context,
                barrierDismissible: true,
                barrierColor: Colors.black54,
                builder:
                    (dialogContext) => InspectionRequestCardDialog(
                      propertyName: itm.companyName ?? "",
                      address: itm.propertyAddress ?? "",
                      dateText: formatDate(itm.createdAt),
                      timeText: formatTime(itm.createdAt),
                      image: const AssetImage(
                        "assets/images/pngs/user_pic.png",
                      ),

                      onDecline: () {
                        Navigator.of(dialogContext).canPop();
                      },

                      onAccept: () {
                        context.read<InspectionRequestedBloc>().add(
                          InspectionRequested(property_id: itm.id),
                        );
                      },
                    ),
              );
            } else if (itm.assignmentStatus == "ongoing") {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder:
                      (_) => MultiBlocProvider(
                        providers: [
                          BlocProvider<CreatedInspectionDetailBloc>(
                            create:
                                (_) => CreatedInspectionDetailBloc(
                                  MainRepository(ApiService()),
                                ),
                          ),
                          BlocProvider<CompleteInspectionSignatureBloc>(
                            create:
                                (_) => CompleteInspectionSignatureBloc(
                                  MainRepository(ApiService()),
                                ),
                          ),
                        ],
                        child: InspectionSummaryScreen(id: itm.inspectionId),
                      ),
                ),
              );
            } else {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder:
                      (_) => MultiBlocProvider(
                        providers: [
                          BlocProvider<StartInspectionBloc>(
                            create:
                                (_) => StartInspectionBloc(
                                  MainRepository(ApiService()),
                                ),
                          ),
                          BlocProvider<InspectionDetailBloc>(
                            create:
                                (_) => InspectionDetailBloc(
                                  MainRepository(ApiService()),
                                ),
                          ),
                        ],
                        child: InspectionDetailScreen(
                          id: itm.id.toString(),
                          isFromHome: true,
                        ),
                      ),
                ),
              );
            }
          },

          child: Card(
            elevation: 0,
            color: Colors.grey.shade100,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: Image.asset(
                      "assets/images/pngs/circle_image.png",
                      width: 38,
                      height: 38,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          itm.companyName ?? "-",
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Manrope',
                            fontSize: 13,

                            color: Color(0xFF182B4D),
                          ),
                        ),
                        Text(
                          itm.propertyAddress ?? "-",
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontWeight: FontWeight.w300,
                            color: Colors.black,
                            fontSize: 12,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _mapStatus(itm.assignmentStatus.toUpperCase()),
                        style: TextStyle(
                          color: _mapStatusColor(itm.assignmentStatus),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                          fontFamily: 'Manrope',
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        formatDate(itm.inspectionDate),
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w300,
                          fontSize: 11,
                          fontFamily: 'Manrope',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

String _mapStatus(String status) {
  if (status.toLowerCase() == "pending") {
    return "PENDING";
  } else if (status.toLowerCase() == "ongoing") {
    return "ONGOING";
  } else if (status.toLowerCase() == "apply_now") {
    return "APPLY NOW";
  } else if (status.toLowerCase() == "completed") {
    return "COMPLETED";
  } else if (status.toLowerCase() == "rejected") {
    return "REJECTED";
  } else {
    return "APPROVED";
  }
}

Color _mapStatusColor(String status) {
  switch (status.toLowerCase()) {
    case 'accepted':
    case 'approved':
    case 'completed':
      return const Color(0xFF25B054);

    case 'ongoing':
      return const Color(0xFFFE9926);

    case 'rejected':
      return const Color(0xFFD71C20);
    case "apply_now":
      return const Color(0xFFF30606);
    case "pending":
      return const Color(0xFF987F05);

    default:
      return const Color(0xFF1B272F);
  }
}

class _DashboardItem extends StatelessWidget {
  final String asset;
  final String value;
  final String label;
  final TextStyle valueStyle;
  final TextStyle labelStyle;
  final Color borderColor;

  const _DashboardItem({
    required this.asset,
    required this.value,
    required this.label,
    required this.valueStyle,
    required this.labelStyle,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 75,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF9E8E8),
          border: Border.all(color: borderColor.withOpacity(0.45), width: 1.6),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.fromLTRB(12, 9, 12, 9),
        child: Stack(
          children: [
            Positioned(
              top: 2,
              right: 2,
              child: Image.asset(
                asset,
                width: 32,
                height: 32,
                fit: BoxFit.contain,
                errorBuilder: (c, e, s) => const SizedBox(),
              ),
            ),
            Positioned(
              left: 0,
              bottom: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value, style: valueStyle, textAlign: TextAlign.left),
                  const SizedBox(height: 2),
                  SizedBox(
                    width: 110,
                    child: Text(
                      label,
                      style: labelStyle,
                      textAlign: TextAlign.left,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// BOTTOM NAV ICON
class _NavIcon extends StatelessWidget {
  final String asset;
  final bool active;

  const _NavIcon({required this.asset, required this.active});

  @override
  Widget build(BuildContext context) {
    return ColorFiltered(
      colorFilter: ColorFilter.mode(
        active ? const Color(0xFFE01818) : Colors.white.withOpacity(0.72),
        BlendMode.srcIn,
      ),
      child: Image.asset(
        asset,
        width: 26,
        height: 26,
        fit: BoxFit.contain,
        errorBuilder:
            (c, e, s) => Icon(
              Icons.circle,
              color: active ? const Color(0xFFE01818) : Colors.white38,
              size: 22,
            ),
      ),
    );
  }
}
