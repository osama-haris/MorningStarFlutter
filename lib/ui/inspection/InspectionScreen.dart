import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:morningstar/bloc/inspection/getInspectionListState.dart';
import 'package:morningstar/bloc/startInspection/StartInspectionBloc.dart';
import 'package:morningstar/ui/home/NotificationScreen.dart';

import '../../bloc/completeInspectionsSignature/CompleteInspectionSignatureBloc.dart';
import '../../bloc/createdInspection/CreatedInspectionDetailBloc.dart';
import '../../bloc/inspection/getInspectionListBloc.dart';
import '../../bloc/inspection/getInspectionListEvent.dart';
import '../../bloc/inspectionDetail/InspectionDetailBloc.dart';
import '../../bloc/inspectionRequest/InspectionRequestedBloc.dart';
import '../../bloc/inspectionRequest/InspectionRequestedEvent.dart';
import '../../bloc/inspectionRequest/InspectionRequestedState.dart';
import '../../network_config/dio/api_service.dart';
import '../../network_config/repositories/main_repository.dart';
import '../../utils/AppLoader.dart';
import '../../utils/extensions.dart';
import '../../widget/InspectionRequestCardDialog.dart';
import 'InspectionDetailScreen.dart';
import 'InspectionSummaryScreen.dart';

class InspectionsScreen extends StatefulWidget {
  const InspectionsScreen({super.key});

  @override
  State<InspectionsScreen> createState() => _InspectionsScreenState();
}

class _InspectionsScreenState extends State<InspectionsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<getInspectionListBloc>().add(getInspectionList());
      AppLoader.show();
    });
  }

  Future<void> _refreshInspections(BuildContext context) async {
    BlocProvider.of<getInspectionListBloc>(
      context,
      listen: false,
    ).add(getInspectionList());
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
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading and bell
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 6),
              child: Stack(
                children: [
                  Row(
                    children: const [
                      Expanded(
                        child: Text(
                          "Inspections",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF182B4D),
                            fontFamily: "Manrope",
                          ),
                        ),
                      ),
                    ],
                  ),

                  // 🔔 Notification Icon Absolute Positioned
                  Positioned(
                    top: 1,
                    right: 3,
                    child: Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        Image.asset(
                          "assets/images/pngs/notification_icon.png",
                          width: 32,
                          height: 32,
                        ),

                        Positioned(
                          top: -2,
                          right: 5,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (_) => const NotificationScreen(),
                                ),
                              );
                            },
                            child: Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                color: primaryRed,
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                child: Text(
                                  "3",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 10,
                                    fontFamily: "Manrope",
                                    height: 1,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => _refreshInspections(context),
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
                          AppLoader.dismiss();
                          _refreshInspections(context);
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

                      if (state is getInspectionListStateFailure) {
                        context.showSnackBar(state.error);
                      }
                    },
                    builder: (context, state) {
                      if (state is getInspectionListStateSuccess) {
                        final inspections = state.data.data ?? [];
                        AppLoader.dismiss();

                        // if (inspections.isEmpty) {
                        //
                        //   return const Center(
                        //     child: Text("No inspections found"),
                        //   );
                        // }

                        if (inspections.isEmpty) {
                          return ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: const [
                              SizedBox(height: 200),
                              Center(
                                child:
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children:  [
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
                              )
                            ],
                          );
                        }

                        return ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.only(
                            left: 12,
                            right: 12,
                            bottom: 8,
                          ),
                          itemCount: inspections.length,
                          itemBuilder: (context, index) {
                            final item = inspections[index];
                            final status =
                                (item.assignmentStatus ?? '')
                                    .trim()
                                    .toLowerCase();

                            return _InspectionTile(
                              asset: "assets/images/pngs/circle_image.png",
                              title: item.companyName,
                              subtitle: item.propertyAddress,
                              status: _mapStatus(item.assignmentStatus),
                              datetime: item.inspectionDate,
                              statusColor: _mapStatusColor(
                                item.assignmentStatus,
                              ),
                              onTap: () {
                                if (status == "pending") {
                                  context.showSnackBar(
                                    "Your request for this Inspection is still pending, please wait for admin approval",
                                    isSuccess: false,
                                  );
                                  return;
                                } else if (status == "completed") {
                                  context.showSnackBar(
                                    "Inspection already completed",
                                    isSuccess: true,
                                  );
                                  return;
                                } else if (status == "apply_now") {
                                  showDialog(
                                    context: context,
                                    barrierDismissible: true,
                                    barrierColor: Colors.black54,
                                    builder:
                                        (
                                          dialogContext,
                                        ) => InspectionRequestCardDialog(
                                          propertyName: item.companyName ?? "",
                                          address: item.propertyAddress ?? "",
                                          dateText: formatDate(item.createdAt),
                                          timeText: formatTime(item.createdAt),
                                          image: const AssetImage(
                                            "assets/images/pngs/user_pic.png",
                                          ),

                                          onDecline: () {
                                            // IMPORTANT: dispatch event here

                                            Navigator.of(
                                              dialogContext,
                                            ).canPop();
                                          },

                                          onAccept: () {
                                            context
                                                .read<InspectionRequestedBloc>()
                                                .add(
                                                  InspectionRequested(
                                                    property_id: item.id,
                                                  ),
                                                );
                                            // Navigator.of(dialogContext).pop();
                                          },
                                        ),
                                  );
                                } else if (status == "ongoing") {
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(
                                      builder:
                                          (_) => MultiBlocProvider(
                                            providers: [
                                              BlocProvider<
                                                CreatedInspectionDetailBloc
                                              >(
                                                create:
                                                    (_) =>
                                                        CreatedInspectionDetailBloc(
                                                          MainRepository(
                                                            ApiService(),
                                                          ),
                                                        ),
                                              ),
                                              BlocProvider<
                                                CompleteInspectionSignatureBloc
                                              >(
                                                create:
                                                    (_) =>
                                                        CompleteInspectionSignatureBloc(
                                                          MainRepository(
                                                            ApiService(),
                                                          ),
                                                        ),
                                              ),
                                            ],
                                            child: InspectionSummaryScreen(
                                              id:
                                                  state
                                                      .data
                                                      .data[index]
                                                      .inspectionId,
                                            ),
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
                                                      MainRepository(
                                                        ApiService(),
                                                      ),
                                                    ),
                                              ),
                                              BlocProvider<
                                                InspectionDetailBloc
                                              >(
                                                create:
                                                    (_) => InspectionDetailBloc(
                                                      MainRepository(
                                                        ApiService(),
                                                      ),
                                                    ),
                                              ),
                                            ],
                                            child: InspectionDetailScreen(
                                              id: item.id.toString(),
                                              isFromHome: false,
                                            ),
                                          ),
                                    ),
                                  );
                                }
                              },
                            );
                          },
                        );
                      }

                      return SizedBox.shrink();
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InspectionTile extends StatelessWidget {
  final String asset;
  final String title;
  final String subtitle;
  final String status;
  final DateTime? datetime;
  final Color statusColor;
  final onTap;

  const _InspectionTile({
    required this.asset,
    required this.title,
    required this.subtitle,
    required this.status,
    required this.datetime,
    required this.statusColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.only(bottom: 8, top: 4),
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(44),
                child: Image.asset(
                  asset,
                  width: 42,
                  height: 42,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Manrope',
                        fontSize: 14,
                        color: Color(0xFF182B4D),
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Manrope',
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
                    status,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      fontFamily: 'Manrope',
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    formatDate(datetime),
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.w300,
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

String formatDate(DateTime? date) {
  if (date == null) return "N/A"; // ya empty string
  return DateFormat('dd/MM/yyyy hh:mm:ss a').format(date.toLocal());
}

String formatTime(DateTime? dt) {
  if (dt == null) return "";
  return DateFormat('hh:mm a').format(dt.toLocal()); // 08:30 PM
}
