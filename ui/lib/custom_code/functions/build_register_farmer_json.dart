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

dynamic buildRegisterFarmerJson(
  String clientId,
  String firstName,
  String? middleName,
  String surname,
  String gender,
  String dateOfBirth,
  String ageGroup,
  String farmerType,
  String? farmerNumber,
  String nrc,
  String? phone,
  String consentComplete,
  List<dynamic>? farms,
  String village,
  String? householdName,
  int homeVetCamp,
  int ward,
  int chief,
  int capturedBy,
) {
// Convert date to ISO format (yyyy-MM-dd).
  String formattedDate;

  try {
    final parsedDate = DateFormat('dd/MM/yyyy').parseStrict(dateOfBirth);
    formattedDate = DateFormat('yyyy-MM-dd').format(parsedDate);
  } catch (_) {
    try {
      final parsedDate = DateTime.parse(dateOfBirth);
      formattedDate = DateFormat('yyyy-MM-dd').format(parsedDate);
    } catch (_) {
      formattedDate = dateOfBirth;
    }
  }

  // Ensure farms is a proper list of JSON objects.
  final List<dynamic> formattedFarms = (farms ?? []).map((farm) {
    if (farm is Map) {
      return Map<String, dynamic>.from(farm);
    }
    return farm;
  }).toList();

  return {
    'client_id': clientId,
    'first_name': firstName.trim(),
    'middle_name':
        middleName?.trim().isEmpty == true ? null : middleName?.trim(),
    'surname': surname.trim(),
    'gender': gender,
    'date_of_birth': formattedDate,
    'age_group': ageGroup,
    'farmer_type': farmerType,
    'farmer_number':
        farmerNumber?.trim().isEmpty == true ? null : farmerNumber?.trim(),
    'nrc': nrc.trim(),
    'phone': phone?.trim().isEmpty == true ? null : phone?.trim(),
    'village': village,
    'household_head_name':
        householdName?.trim().isEmpty == true ? null : householdName?.trim(),
    'home_vet_camp': homeVetCamp,
    'ward': ward,
    'chief': chief,
    'consent_complete': consentComplete,
    'farms': formattedFarms,
  };
}
