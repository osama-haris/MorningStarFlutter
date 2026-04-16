import 'package:flutter/material.dart';

class InspectionSummaryCard extends StatelessWidget {
  final String name;
  final String address;
  final String propertyType;
  final String systemType;
  final String sprinklerCount;
  final String waterPressure;
  final String overallStatus;
  final Color statusColor;
  final List<String> testResults;

  const InspectionSummaryCard({
    super.key,
    required this.name,
    required this.address,
    required this.propertyType,
    required this.systemType,
    required this.sprinklerCount,
    required this.waterPressure,
    required this.overallStatus,
    required this.statusColor,
    required this.testResults,
  });

  @override
  Widget build(BuildContext context) {
    return
      Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade200, width: 1),
      ),
      margin: const EdgeInsets.only(bottom: 16, top: 2),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
        child: Column(
          children: [
            // Top Row with image and name/address
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 21,
                  backgroundImage: AssetImage('assets/images/pngs/user_pic.png'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 17,
                          color: Color(0xFF212121),
                          fontFamily: 'Manrope',
                        ),
                      ),
                      Text(
                        address,
                        style: const TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Color(0xFF484848),
                          fontFamily: 'Manrope',
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
            const SizedBox(height: 14),
            const Divider(),
            // Property/system type/sprinkler/water
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Property Type",
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          color: Color(0xFF888888),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        propertyType,
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          color: Color(0xFF232528),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Sprinkler Count",
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          color: Color(0xFF888888),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        sprinklerCount,
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          color: Color(0xFF232528),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "System Type",
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          color: Color(0xFF888888),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        systemType,
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Water Pressure:",
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          color: Colors.black,
                          fontSize: 13,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      Text(
                        waterPressure,
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          color: Color(0xFF232528),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
            const SizedBox(height: 14),
            const Divider(),
            Row(
              children: [
                const Text(
                  "Overall Status",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Manrope',
                    color: Color(0xFF111111),
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 17),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.19),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Text(
                    overallStatus,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.w800,
                      fontFamily: 'Manrope',
                      fontSize: 15,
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

// -- Below: Example for the Test Results list card from image

class TestResultsListCard extends StatelessWidget {
  final List<String> testResults;
  const TestResultsListCard({Key? key, required this.testResults})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(top: 0, bottom: 0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade200, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
        child: Column(
          children: testResults.map((e) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      e,
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const Icon(Icons.check_circle_rounded,
                      color: Color(0xFF31C478), size: 24),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

