import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:morningstar/bloc/applications/getApplicationsListBloc.dart';
import 'package:morningstar/utils/extensions.dart';

import '../../bloc/applications/getApplicationsListEvent.dart';
import '../../bloc/applications/getApplicationsListState.dart';
import '../../utils/AppLoader.dart';
import '../../widget/MyApplicationsApplyCardDialog.dart';

class MyApplications extends StatefulWidget {
  const MyApplications({super.key});

  @override
  State<MyApplications> createState() => _MyApplicationsScreenState();
}

class _MyApplicationsScreenState extends State<MyApplications> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<getApplicationsListBloc>().add(
        getApplicationsList(assigned: true),
      );
      AppLoader.show();
    });
  }

  Future<void> _refreshInspections(BuildContext context) async {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<getApplicationsListBloc>().add(
        getApplicationsList(assigned: true),
      );
      AppLoader.show();
    });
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
      body: RefreshIndicator(
        onRefresh: () => _refreshInspections(context),
        child: MultiBlocListener(
          listeners: [
            BlocListener<getApplicationsListBloc, getApplicationsListState>(
              listener: (context, state) {
                if (state is getApplicationsListLoading) {
                  AppLoader.show();
                  return;
                } else {
                  AppLoader.dismiss();
                }

                if (state is getApplicationsListSuccess) {
                  AppLoader.dismiss();
                }
                if (state is getApplicationsListFailure) {
                  context.showSnackBar(state.error);
                }
                if (state is getApplicationsListNetworkError) {
                  context.showSnackBar("No Network Available");
                }
              },
            ),
          ],
          child: BlocConsumer<
            getApplicationsListBloc,
            getApplicationsListState
          >(
            listener: (context, state) {
              if (state is getApplicationsListLoading) {
                AppLoader.show();
              } else {
                AppLoader.dismiss();
              }
              if (state is getApplicationsListFailure) {
                context.showSnackBar(state.error);
              }
              if (state is getApplicationsListNetworkError) {
                context.showSnackBar("No Network Available", isSuccess: true);
              }
            },
            builder: (context, state) {
              // Always safe to default to empty array
              List inspections = [];
              if (state is getApplicationsListSuccess) {
                inspections = state.data.data ?? [];
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TOP fixed header
                  Padding(
                    padding: const EdgeInsets.fromLTRB(22, 22, 22, 6),
                    child: Row(
                      children: const [
                        Expanded(
                          child: Text(
                            "My Applications",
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
                  ),
                  const SizedBox(height: 10),

                  // LIST scrolls only this section
                  Expanded(
                    child: Builder(
                      builder: (_) {
                        if (state is getApplicationsListLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (state is getApplicationsListSuccess) {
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
                                        "No Applications found",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black54,
                                          fontFamily: 'Manrope',
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        "You have not Applied  any inspection yet.",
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
                            padding: const EdgeInsets.only(
                              left: 12,
                              right: 12,
                              bottom: 8,
                              top: 0,
                            ),
                            itemCount: inspections.length,
                            itemBuilder: (context, index) {
                              final item = inspections[index];
                              return _InspectionTile(
                                asset: "assets/images/pngs/circle_image.png",
                                title: item.property.companyName,
                                subtitle: item.property.propertyAddress,
                                status: _mapStatus(
                                  item.property.assignmentStatus,
                                ),
                                datetime: item.property.inspectionDate,
                                statusColor: _mapStatusColor(
                                  item.property.assignmentStatus,
                                ),
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    barrierDismissible: true,
                                    barrierColor: Colors.black54,
                                    builder:
                                        (
                                          dialogContext,
                                        ) => MyApplicationsApplyCardDialog(
                                          status:
                                              item.property.assignmentStatus
                                                  .toUpperCase() ??
                                              "",
                                          appliedAt: formatDate(item.appliedAt),
                                          propertyType:
                                              item.property.propertyType,
                                          typeOfService:
                                              item.property.typeOfService,
                                          propertyName:
                                              item.property.companyName ?? "",
                                          address:
                                              item.property.propertyAddress ??
                                              "",
                                          dateText: formatDate(item.property.inspectionDate),
                                          timeText: formatTime(item.appliedAt),
                                          onDecline: () {
                                            Navigator.of(
                                              dialogContext,
                                            ).canPop();
                                          },
                                        ),
                                  );
                                },
                              );
                            },
                          );
                        }
                        if (state is getApplicationsListFailure) {
                          return Center(child: Text(state.error));
                        }
                        if (state is getApplicationsListNetworkError) {
                          return const Center(
                            child: Text("No Network Available"),
                          );
                        }
                        return const SizedBox(height: 120);
                      },
                    ),
                  ),
                ],
              );
            },
          ),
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
                        fontSize: 16,
                        color: Color(0xFF182B4D),
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Manrope',
                        color: Colors.black,
                        fontSize: 12.5,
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
                      fontSize: 13,
                      fontFamily: 'Manrope',
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(formatDate(datetime),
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
  return status.toUpperCase(); // optional extension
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
