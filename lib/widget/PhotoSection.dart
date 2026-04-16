
import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class PhotoSection extends StatefulWidget {
  final void Function(List<String?> allPaths)? onChanged; // <--- add this

  const PhotoSection({Key? key, this.onChanged}) : super(key: key);

  @override
  State<PhotoSection> createState() => _PhotoSectionState();
}

class _PhotoSectionState extends State<PhotoSection> {
  bool showDeficiencyCard = false;

  final List<String> labels = [
    "System Overview",
    "Control Valve",
    "Water Supply",
    "Alarm Panel",
  ];
  List<XFile?> images = [null, null, null, null];

  Future<void> _pickImage(int index, ImageSource source) async {
    final picker = ImagePicker();
    final XFile? picked = await picker.pickImage(source: source, imageQuality: 85);
    if (picked != null) {
      setState(() {
        images[index] = picked;
      });
      // Notify parent every time an image is picked/changed
      widget.onChanged?.call(images.map((img) => img?.path).toList());
    }
  }

  Widget photoBox(int index) {
    return Container(
      height: 180,
      width: 180,
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey.shade400,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: DottedBorder(
        borderType: BorderType.RRect,
        color: Colors.grey.shade400,
        dashPattern: const [5, 3],
        radius: const Radius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 2.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (images[index] != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(
                    File(images[index]!.path),
                    height: 100,
                    width: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.refresh, color: Color(0xFFE01818)),
                      tooltip: 'Retake/Replace',
                      onPressed: () => _pickImage(index, ImageSource.camera),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.grey),
                      tooltip: 'Delete',
                      onPressed: () => setState(() {

                        images[index] = null;
                        widget.onChanged?.call(images.map((img) => img?.path).toList());

                      }),
                    ),
                  ],
                ),
              ] else ...[
                const Icon(Icons.camera_alt_outlined, size: 25, color: Color(0xFFBABABA)),
                const SizedBox(height: 9),
                Text(
                  labels[index],
                  style: const TextStyle(
                    fontSize: 12,
                    fontFamily: 'Manrope',
                    color: Color(0xFF716F6F),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.camera, color: Color(0xFFE01818)),
                      tooltip: 'Take photo',
                      onPressed: () => _pickImage(index, ImageSource.camera),
                    ),
                    const SizedBox(width: 6),
                    IconButton(
                      icon: const Icon(Icons.photo_library, color: Color(0xFFE01818)),
                      tooltip: 'Choose from gallery',
                      onPressed: () => _pickImage(index, ImageSource.gallery),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView( // prevent overflow!
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          const Text(
            "Required Photos",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              fontFamily: 'Manrope',
              color: Color(0xFF111111),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              photoBox(0),
              const SizedBox(width: 10),
              photoBox(1),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              photoBox(2),
              const SizedBox(width: 10),
              photoBox(3),
            ],
          ),
          const SizedBox(height: 28),
          const Text(
            "Deficiency Photos",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              fontFamily: 'Manrope',
              color: Color(0xFF111111),
            ),
          ),
          const SizedBox(height: 10),
          if (!showDeficiencyCard)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 28),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey.shade300, width: 1),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(
                    Icons.warning_amber_rounded,
                    color: Color(0xFFBABABA),
                    size: 34,
                  ),
                  SizedBox(height: 6),
                  Text(
                    "No deficiencies documented",
                    style: TextStyle(
                      color: Color(0xFF757575),
                      fontFamily: 'Manrope',
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            )
          else
            // DeficiencyCard(
            //   index: 0,
            //   onCancel: () {
            //     setState(() {
            //       showDeficiencyCard = false;
            //     });
            //   },
            // ),


          const SizedBox(height: 17),
          // SizedBox(
          //   width: 150,
          //   height: 38,
          //   child: OutlinedButton.icon(
          //     style: OutlinedButton.styleFrom(
          //       side: const BorderSide(color: Color(0xFFE01818), width: 1.7),
          //       foregroundColor: const Color(0xFFE01818),
          //       shape: RoundedRectangleBorder(
          //         borderRadius: BorderRadius.circular(8),
          //       ),
          //     ),
          //     onPressed: () {
          //       setState(() {
          //         showDeficiencyCard = true;
          //       });
          //     },
          //     icon: const Icon(Icons.add, color: Color(0xFFE01818)),
          //     label: const Text(
          //       "Add Deficiency",
          //       style: TextStyle(
          //         fontWeight: FontWeight.w600,
          //         fontFamily: 'Manrope',
          //         color: Color(0xFFE01818),
          //         fontSize: 10,
          //       ),
          //     ),
          //   ),
          // ),
          const SizedBox(height: 14),
        ],
      ),
    );
  }
}