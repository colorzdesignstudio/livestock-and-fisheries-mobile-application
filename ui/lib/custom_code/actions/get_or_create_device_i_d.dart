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

// generate a device ID when initiated.
import 'package:uuid/uuid.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<String> getOrCreateDeviceID() async {
  final prefs = await SharedPreferences.getInstance();

  const key = 'device_id';

  // Check if a device ID already exists
  String? deviceID = prefs.getString(key);

  if (deviceID != null && deviceID.isNotEmpty) {
    return deviceID;
  }

  // Generate a new UUID if one doesn't exist
  deviceID = const Uuid().v4();

  // Save it permanently on this installation
  await prefs.setString(key, deviceID);

  return deviceID;
}
