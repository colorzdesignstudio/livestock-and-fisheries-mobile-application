// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/flutter_flow/flutter_flow_util.dart';

Future<bool> findSavedFarmerByNrcAndPhone(
  String nrc,
  String phone,
) async {
  final farmers = FFAppState().farmers;
  final normalizedNrc = nrc.trim();
  final farmer = farmers.cast<Map<String, dynamic>?>().firstWhere(
        (item) => item?['nrc']?.toString().trim() == normalizedNrc,
        orElse: () => null,
      );

  if (farmer == null) {
    return false;
  }

  return farmer['phone']?.toString().trim() == phone.trim();
}
