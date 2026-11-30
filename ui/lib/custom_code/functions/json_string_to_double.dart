import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/custom_auth/auth_util.dart';

double jsonStringToDouble(String jsonString) {
  try {
    // Parse the string into a double
    double parsedDouble = double.parse(jsonString);

    print('Parsed Double: $parsedDouble');

    return parsedDouble;
  } catch (e) {
    print('Error parsing double: $e');
    // Return 0.0 as a fallback
    return 0.0;
  }
}
