import 'package:flutter/material.dart';

ThemeData themeData = ThemeData(
  // colorSchemeSeed: ColorScheme.fromSeed(seedColor: Colors.tealAccent),
  primaryColor: const Color(0xFFFF0000), // Main background (Red)
  scaffoldBackgroundColor: Colors.white, // Light Red/Pinkish background

  textTheme: const TextTheme(
    displayLarge: TextStyle(
      fontSize: 30,
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w900, // Black
      color: Color(0xFFFFE5E5), // White text for contrast
    ),
    displayMedium: TextStyle(
      fontSize: 25,
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w700, // Bold
      color: Colors.black,
    ),
    bodyLarge: TextStyle(
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w400, // Regular
      color: Colors.black,
    ),
    bodyMedium: TextStyle(
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w300, // Light
      color: Colors.black,
    ),
    bodySmall: TextStyle(
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w100, // Thin
      color: Colors.black54,
    ),
    labelLarge: TextStyle(
      fontSize: 20,
      fontFamily: "Roboto",
      fontWeight: FontWeight.w900,
      color: Colors.white,
      overflow: TextOverflow.ellipsis,
    ),
    labelMedium: TextStyle(
      fontSize: 15,
      fontFamily: "Roboto",
      fontWeight: FontWeight.w400,
      color: Colors.white,
      overflow: TextOverflow.ellipsis,
    ),
    headlineSmall: TextStyle(
      fontSize: 15,
      fontFamily: "Roboto",
      fontWeight: FontWeight.w400, // Thin
      color: Colors.red,
      overflow: TextOverflow.ellipsis,
    ),
    headlineLarge: TextStyle(
      fontSize: 30,
      fontFamily: "Roboto",
      fontWeight: FontWeight.bold, // Thin
      color: Colors.black87,
      overflow: TextOverflow.ellipsis,
    ),
    headlineMedium: TextStyle(
      fontSize: 20,
      fontFamily: "Roboto",
      fontWeight: FontWeight.w100, // Thin
      color: Colors.black87,
      overflow: TextOverflow.ellipsis,
    ),
  ),
  dialogTheme: DialogTheme(
    backgroundColor: Color(0xFFFFCCCC), // Background color of the dialog
    titleTextStyle: const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.black, // Title text color
    ),
    contentTextStyle: const TextStyle(
      fontSize: 16,
      color: Colors.black87, // Content text color
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12.0), // Rounded corners
    ),
    elevation: 8.0, // Elevation for shadow effect
  ),

  popupMenuTheme: PopupMenuThemeData(
    textStyle: const TextStyle(color: Colors.white), // Make text white
  ),
  buttonTheme: ButtonThemeData(
    buttonColor: const Color(0xFFC70039), // Dark Red Button
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    textTheme: ButtonTextTheme.primary,
  ),
  cardColor: const Color(0xFFFFCCCC), // Light Red Section Background
  appBarTheme: const AppBarTheme(
    actionsIconTheme: IconThemeData(size: 24, color: Color(0xFFC70039)),
    titleTextStyle: TextStyle(
      fontFamily: 'Roboto',
      color: Color(0xFFC70039),
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),
    color: Color(0xFFFFCCCC),
    // color: Color(0xFFFFE5E5), // Dark Red AppBar
    iconTheme: IconThemeData(color: Color(0xFFC70039)),
  ),
  iconTheme: const IconThemeData(
    color: Color(0xFFFFE5E5),
    size: 24,
  ), // Deep Red Icons
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(60), // Soft rounded edges
    ),
    backgroundColor: Color(0xFF264E36),
  ),
  cardTheme: CardTheme(color: const Color(0xFFFFE5E5)),
  // Updated ColorScheme with red-based colors
  colorScheme: const ColorScheme(
    primary: Color(0xFFFF4D4D), // Soft Red (Used for buttons, highlights)
    onPrimary: Color(0xFFFFFFFF), // White text on primary
    secondary: Color(0xFFFFE5E5), // Dark Red Confirm Button
    onSecondary: Colors.black54, // White Text on Buttons
    surface: Color(0xFFC70039), // Light Red Surface
    onSurface: Colors.black, // Black text/icons on surface
    error: Color(0xFFB30000), // Deep Red Error
    onError: Colors.white, // White text/icons on error
    brightness: Brightness.light, // Light mode
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      textStyle: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0), // Rounded corners
      ),
      backgroundColor: const Color(0xFFC70039), // Dark Red Button
      foregroundColor: Colors.white, // White Text
      elevation: 4.0, // Button elevation
    ),
  ),
);
