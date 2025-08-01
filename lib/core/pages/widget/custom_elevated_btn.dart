import 'package:flutter/material.dart';

class CustomElevatedBtn extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onPressed;
  final bool processing;
  const CustomElevatedBtn({
    super.key,
    required this.title,
    required this.icon,
    required this.onPressed,
    this.processing = false,
  });

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        disabledBackgroundColor: Colors.grey, // ✅ Custom disabled color
        disabledForegroundColor:
            Colors.white70, // ✅ Text & icon color when disabled
        foregroundColor: themeData.colorScheme.onPrimary, // Text & icon color
        backgroundColor: themeData.colorScheme.primary, // Button color
        elevation: 0, // Removes shadow
        textStyle: TextStyle(color: themeData.colorScheme.onPrimary),
        iconColor: themeData.colorScheme.onPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8), // ✅ Reduce roundness
        ),
      ),
      onPressed: processing ? null : onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min, // Prevents excessive width
        children: [
          Text(title),
          SizedBox(width: 4),
          SizedBox(
            width: 20, // Set desired width
            height: 20, // Set desired height
            child:
                processing
                    ? CircularProgressIndicator(
                      color: Colors.amber,
                      strokeWidth: 3, // Optional: Reduce thickness
                    )
                    : Icon(icon),
          ),
        ],
      ),
    );
  }
}
