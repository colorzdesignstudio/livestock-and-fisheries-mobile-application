import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'nav_bar_widget.dart' show NavBarWidget;
import 'package:flutter/material.dart';

class NavBarModel extends FlutterFlowModel<NavBarWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - generateBatchID] action in IconButton widget.
  String? generateBatchID;
  // Stores action output result for [Custom Action - getOrCreateDeviceID] action in IconButton widget.
  String? generateDeviceID;
  // Stores action output result for [Backend Call - API (Add Farmers BULK)] action in IconButton widget.
  ApiCallResponse? apiAddFarmers;
  // Stores action output result for [Backend Call - API (Get Farmers)] action in IconButton widget.
  ApiCallResponse? getFarmers;
  // Stores action output result for [Backend Call - API (Forecast)] action in IconButton widget.
  ApiCallResponse? getWeatherSync;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
