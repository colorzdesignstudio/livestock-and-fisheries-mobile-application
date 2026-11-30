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

dynamic buildFarmJson(
  String? uuid,
  String name,
  String village,
  double? latitude,
  double? longitude,
  String? locationDescription,
  String? vetCamp,
  List<dynamic>? livestock,
) {
  // Convert livestock into actual JSON objects.
  final List<dynamic> formattedLivestock = (livestock ?? []).map((item) {
    if (item is Map) {
      return Map<String, dynamic>.from(item);
    }

    if (item is String) {
      final decoded = jsonDecode(item);

      if (decoded is Map) {
        return Map<String, dynamic>.from(decoded);
      }
    }

    throw FormatException(
      'Each livestock item must be a valid JSON object.',
    );
  }).toList();

  return {
    'uuid': uuid?.trim().isEmpty == true ? null : uuid?.trim(),
    'name': name.trim(),
    'village': village.trim(),
    'latitude': latitude,
    'longitude': longitude,
    'location_description': locationDescription?.trim().isEmpty == true
        ? null
        : locationDescription?.trim(),
    'vet_camp': vetCamp,
    'livestock': formattedLivestock,
  };
}
