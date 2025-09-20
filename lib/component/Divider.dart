import 'package:flutter/material.dart';

class DividerComponent extends StatelessWidget {
  final String text;
  const DividerComponent({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 5.0),
      child: Center(
        child: Row(
          children: [
            // Left line - takes all available space half
            Expanded(
              child: Divider(
                color: Colors.grey, // Color of the line
                thickness: 1, // Thickness of the line
              ),
            ),

            // Text in the middle with padding
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                text,
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Right line - takes all available space half
            Expanded(child: Divider(color: Colors.grey, thickness: 1)),
          ],
        ),
      ),
    );
  }
}
