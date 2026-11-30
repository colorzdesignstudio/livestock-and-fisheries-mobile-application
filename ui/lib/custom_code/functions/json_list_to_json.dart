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

dynamic jsonListToJson(List<dynamic> jsonList) {
  if (jsonList == null || jsonList.isEmpty) {
    return <dynamic>[];
  }

  return jsonList.map((item) {
    final decoded = jsonDecode(item);

    if (decoded is! Map) {
      throw FormatException(
        'Each livestock item must be a valid JSON object.',
      );
    }

    return Map<String, dynamic>.from(decoded);
  }).toList();
}
