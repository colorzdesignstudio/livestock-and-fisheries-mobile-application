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
  String ward,
  int chief,
  String status,
  String capturedBy,
) {
  return {
    'client_id': clientId,
    'first_name': firstName,
    'middle_name': middleName?.isEmpty == true ? null : middleName,
    'surname': surname,
    'gender': gender,
    'date_of_birth': dateOfBirth,
    'age_group': ageGroup,
    'farmer_type': farmerType,
    'farmer_number': farmerNumber?.isEmpty == true ? null : farmerNumber,
    'nrc': nrc,
    'phone': phone?.isEmpty == true ? null : phone,
    'village': village,
    'household_head_name': householdName,
    'home_vet_camp': homeVetCamp,
    'ward': ward,
    'chief': chief,
    'status': status,
    'captured_by': capturedBy,
    'consent_complete': consentComplete,
    'farms': farms,
  };
}
