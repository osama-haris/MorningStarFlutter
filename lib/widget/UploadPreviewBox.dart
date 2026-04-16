import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';

class UploadPreviewBox extends StatelessWidget {
  final String? imageUrl; // Added to show uploaded image
  final VoidCallback onRemove;

  const UploadPreviewBox({
    Key? key,
    required this.onRemove,
    this.imageUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        DottedBorder(
          color: const Color(0xFFE01818),
          strokeWidth: 1.4,
          dashPattern: const [6, 5],
          borderType: BorderType.RRect,
          radius: const Radius.circular(18),
          child: Container(
            width: 105,
            height: 105,
            decoration: BoxDecoration(
              color: const Color(0xFFFDF8F6),
              borderRadius: BorderRadius.circular(18),
              image: imageUrl != null
                  ? DecorationImage(
                image: NetworkImage(imageUrl!),
                fit: BoxFit.cover,
              )
                  : null,
            ),
            child: imageUrl == null
                ? const Center(
              child: Icon(
                Icons.upload_file,
                size: 30,
                color: Color(0xFFE01818),
              ),
            )
                : null,
          ),
        ),
        // Remove button
        if (imageUrl != null)
          Positioned(
            top: -5,
            right: -5,
            child: GestureDetector(
              onTap: onRemove,
              child: Container(
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                  color: Color(0xFFE01818),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, color: Colors.white, size: 22),
              ),
            ),
          ),
      ],
    );
  }
}
