import 'package:flutter/material.dart';
import 'package:flutter_kit/core/utils/appcolors.dart';

void showSnackBar(BuildContext context, int type, String message) {
  Color backgroundColor =
      type == 1
          ? Colors
              .green // Success
          : type == 2
          ? Colors
              .orange // Warning
          : Colors.red; // Error

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      duration: const Duration(seconds: 5),
      backgroundColor: backgroundColor,
      content: Text(message, style: themeData.textTheme.labelMedium),
    ),
  );
}
