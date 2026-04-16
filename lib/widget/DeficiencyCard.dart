import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';

class DeficiencyCard extends StatelessWidget {
  final int index;
  final VoidCallback onCancel;

  const DeficiencyCard({Key? key, required this.index, required this.onCancel})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final borderColor = Colors.grey.shade300;
    return

      Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 0),
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: borderColor),
        borderRadius: BorderRadius.circular(14),
      ),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(13, 10, 10, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title and Cancel
            Row(
              children: [
                Expanded(
                  child: Text(
                    "Deficiency #${index + 1}",
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Manrope',
                      color: Color(0xFF212121),
                      fontSize: 14,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: onCancel,
                  child: const Icon(
                    Icons.cancel,
                    color: Color(0xFFD83A3A),
                    size: 26,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),

            // Component/Area
            const Text(
              "Component/Area",
              style: TextStyle(
                color: Color(0xFF666666),
                fontSize: 14,
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 6),
            TextField(
              decoration: InputDecoration(
                hintText: "3g:. control value in basement",
                hintStyle: const TextStyle(
                  color: Colors.black,
                  fontFamily: 'Manrope',

                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: borderColor),
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 13,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: borderColor),
                ),
              ),
            ),
            const SizedBox(height: 13),

            // Description
            const Text(
              "Description",
              style: TextStyle(
                color: Color(0xFF666666),
                fontSize: 14,
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 6),
            TextField(
              minLines: 2,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Describe the deficiency...",
                hintStyle: const TextStyle(
                  color: Colors.black,
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: borderColor),
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 13,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: borderColor),
                ),
              ),
            ),
            const SizedBox(height: 13),

            // Severity Level & Checkbox
            Row(
              children: [
                SizedBox(
                  width: 150,
                  height: 35,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "4",
                      hintStyle: const TextStyle(
                        color: Color(0xFF20232A),
                        fontFamily: 'Manrope',

                        fontWeight: FontWeight.w400,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: borderColor),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: borderColor),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Row(
                    children: [
                      Checkbox(
                        value: false,
                        onChanged: (_) {},
                        side: BorderSide(color: Colors.black, width: 1.2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      const Text(
                        "Corrected on site",
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 13),

            // Upload Photo Button
            DottedBorder(
              borderType: BorderType.RRect,
              dashPattern: [6, 4],
              radius: const Radius.circular(11),
              color: Colors.grey.shade400,
              child: Container(
                height: 75,
                width: double.infinity,
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(
                      Icons.camera_alt_outlined,
                      size: 28,
                      color: Color(0xFFBABABA),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Upload Photo",
                      style: TextStyle(
                        color: Color(0xFFBABABA),
                        fontFamily: 'Manrope',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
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
