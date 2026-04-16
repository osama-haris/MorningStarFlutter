import 'package:flutter/material.dart';

class InspectionTypeCards extends StatelessWidget {
  const InspectionTypeCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            InspectionCard(
              label: 'Wet',
              imagePath: 'assets/icons/wet_icon.png', // aap ka image path
              isSelected: true,
            ),
            InspectionCard(
              label: 'Dry',
              imagePath: 'assets/icons/dry_icon.png',
              isSelected: false,
            ),
          ],
        ),
        const SizedBox(height: 20),
        InspectionCard(
          label: 'Pre-Action',
          imagePath: 'assets/icons/pre_action.png',
          isSelected: false,
          isFullWidth: true,
        ),
      ],
    );
  }
}

class InspectionCard extends StatelessWidget {
  final String label;
  final String imagePath;
  final bool isSelected;
  final bool isFullWidth;

  const InspectionCard({
    super.key,
    required this.label,
    required this.imagePath,
    this.isSelected = false,
    this.isFullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return

      Container(
      width: isFullWidth ? MediaQuery.of(context).size.width * 0.9 : 120,
      height: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSelected ? Colors.red : Colors.grey,
          width: 2,
        ),
        boxShadow: isSelected
            ? [BoxShadow(color: Colors.red.withOpacity(0.2), blurRadius: 4)]
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            imagePath,
            width: 32,
            height: 32,
            color: isSelected ? Colors.red : Colors.grey,
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.red : Colors.grey[700],
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
