import 'package:flutter/material.dart';

class MyApplicationsApplyCardDialog extends StatelessWidget {
  final String title;
  final String propertyName;
  final String address;
  final String status;
  final String appliedAt;
  final String dateText;
  final String timeText;
  final String propertyType;
  final String typeOfService;
  final VoidCallback onDecline;

  const MyApplicationsApplyCardDialog({
    super.key,
    this.title = "Applied Inspection Request Detail",
    required this.propertyName,
    required this.address,
    required this.status,
    required this.appliedAt,
    required this.dateText,
    required this.timeText,
    required this.propertyType,
    required this.typeOfService,
    required this.onDecline,
  });

  @override
  Widget build(BuildContext context) {
    const red = Color(0xFFE01818);

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Divider(color: Colors.grey.shade300, height: 1),
                  const SizedBox(height: 14),

                  _InfoRow(label: "Status", value: status),
                  _InfoRow(label: "Company Name", value: propertyName),
                  _InfoRow(label: "Applied Date", value: appliedAt),
                  _InfoRow(label: "Created At", value: dateText),
                  _InfoRow(label: "Property Type", value: propertyType),
                  _InfoRow(label: "Type of Service", value: typeOfService),
                  _InfoRow(label: "Address", value: address),

                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: red,
                            side: const BorderSide(color: red, width: 1.2),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            Navigator.of(context).pop();
                            onDecline();
                          },
                          child: const Text(
                            "Cancel",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              "$label:",
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Color(0xFF374151),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: Color(0xFF182B4D),
              ),
            ),
          ),
        ],
      ),
    );
  }
}