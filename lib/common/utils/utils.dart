import 'dart:developer';

import 'package:flutter/foundation.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

void console(String message) {
  if (kDebugMode) {
    log(message);
  }
}

String? validateField(String? data, {bool isEmail = false}) {
  if (data == null || data.isEmpty) {
    return "Field cannot be empty";
  }

  if (isEmail) {
    // Correctly escaped regular expression for validating email format
    final emailRegex = RegExp(
        r"^[a-zA-Z0-9!#$%&'*+/=?^_`{|}~.-]+@[a-zA-Z0-9-]+(\.[a-zA-Z]{2,})+$");

    // Length constraints
    if (data.length > 254) {
      return "Email cannot exceed 254 characters";
    }

    final parts = data.split('@');
    if (parts.length != 2) {
      return "Invalid email format";
    }

    final localPart = parts[0];

    if (localPart.length > 64) {
      return "Local part of the email cannot exceed 64 characters";
    }

    if (!emailRegex.hasMatch(data)) {
      return "Invalid email format";
    }
  }

  return null;
}

String? validatePassword(String? password) {
  if (password == null || password.isEmpty) {
    return "Password cannot be empty";
  }
  final passwordRegExp = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$');
  if (!passwordRegExp.hasMatch(password)) {
    return "Password must include one lowercase, one uppercase, one number, and one special character.";
  }
  return null;
}

String obfuscatePhoneNumber(String phoneNumber) {
  if (phoneNumber.length < 4) {
    return phoneNumber; // If the number is too short, return as-is
  }
  // Keep the first 4 characters and the last 2 characters
  String prefix = phoneNumber.substring(0, 4); // e.g., "+123"
  String suffix = phoneNumber.substring(phoneNumber.length - 2); // e.g., "34"
  String masked = '*' *
      (phoneNumber.length - prefix.length - suffix.length); // e.g., "*******"
  return '$prefix$masked$suffix';
}

String obfuscateEmail(String email) {
  final parts = email.split('@');
  if (parts.length != 2 || parts[0].isEmpty || parts[1].isEmpty) {
    return email; // Return the email as-is if it's not valid
  }
  String username = parts[0];
  String domain = parts[1];
  String maskedUsername = username[0] +
      '*' * (username.length - 1); // Mask all but the first character
  return '$maskedUsername@$domain';
}
