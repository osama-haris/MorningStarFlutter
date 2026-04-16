import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:morningstar/ui/home/HomeScreen.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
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
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading and back button with centered "Notification" title
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 22, 1, 6),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (_) =>  HomeScreen()),
                        );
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
                      "Notification",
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
            const SizedBox(height: 3),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(left: 12, right: 12, bottom: 8),
                children: const [
                  _NotificationTile(
                    title: "Subscription Expiring Soon",
                    subtitle:
                        "Your current subscription will expire in 3 days. ",
                    time: "5 min ago",
                  ),
                  _NotificationTile(
                    title: "Complete Your Profile",
                    subtitle:
                        "Upload your profile picture and documents to complete your profile and start receiving jobs. ",
                    time: "15 min ago",
                  ),
                  _NotificationTile(
                    title: "Job Completed",
                    subtitle:
                        "You successfully marked job #2458 as completed. ",
                    time: "1 hrs ago",
                  ),
                  _NotificationTile(
                    title: "System Update",
                    subtitle: "Update now to enjoy improved performance. ",
                    time: "3 hrs ago",
                  ),
                  _NotificationTile(
                    title: "Subscription Expiring Soon",
                    subtitle:
                        "Your current subscription will expire in 3 days. ",
                    time: "5 min ago",
                  ),
                  _NotificationTile(
                    title: "Job Completed",
                    subtitle: "You successfully marked job #2458 as completed.",
                    time: "1 hrs ago",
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

class _NotificationTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;

  const _NotificationTile({
    required this.title,
    required this.subtitle,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8, top: 4),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: Color(0xFFE0E0E0), width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontFamily: 'Manrope',
                fontSize: 16,
                color: Color(0xFF182B4D),
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              subtitle,
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontFamily: 'Manrope',
                color: Colors.black.withOpacity(0.6),
                fontSize: 14,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              time,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w300,
                fontSize: 14,
                fontFamily: 'Manrope',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
