import 'package:flutter/material.dart';

final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

class Validators {
  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter your email";
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return "Enter a valid email";
    }
    return null;
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter your password";
    }
    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }

  static String? intValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter a number";
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return "Only numeric values are allowed";
    }
    if (int.tryParse(value) == 0) {
      return "Number must be greater than zero";
    }
    return null; // Valid input
  }

  static String? allTrueBoolValidator(Map<String, bool>? value) {
    if (value == null || value.isEmpty) {
      return "No items to validate.";
    }

    // Check if any value is false
    if (value.containsValue(false)) {
      return "All items must be checked.";
    }

    return null; // Valid input (all values are true)
  }
}
