import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_widget.dart' show LoginWidget;
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class LoginModel extends FlutterFlowModel<LoginWidget> {
  ///  Local state fields for this page.

  bool keepLoggedIn = true;

  bool success = false;

  bool red = false;

  bool clicked = false;

  bool show = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Get Coordinates Reverse)] action in Login widget.
  ApiCallResponse? getCoordinates;
  // State field(s) for emailAddressMobile widget.
  FocusNode? emailAddressMobileFocusNode;
  TextEditingController? emailAddressMobileTextController;
  String? Function(BuildContext, String?)?
      emailAddressMobileTextControllerValidator;
  // State field(s) for passwordMobile widget.
  late FocusNode passwordMobilePasswordVisibilityFocusNode;
  FocusNode? passwordMobileFocusNode;
  TextEditingController? passwordMobileTextController;
  late bool passwordMobileVisibility;
  String? Function(BuildContext, String?)?
      passwordMobileTextControllerValidator;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Stores action output result for [Backend Call - API (Get Token)] action in submit widget.
  ApiCallResponse? loginAPI;
  // Stores action output result for [Backend Call - API (CSRF Token)] action in submit widget.
  ApiCallResponse? apiCSRF;
  AudioPlayer? soundPlayer;
  // Stores action output result for [Backend Call - API (Get Farmers)] action in submit widget.
  ApiCallResponse? apiFarmers;
  // Stores action output result for [Backend Call - API (Forecast)] action in submit widget.
  ApiCallResponse? getWeather;

  @override
  void initState(BuildContext context) {
    passwordMobilePasswordVisibilityFocusNode = FocusNode();
    passwordMobileVisibility = false;
  }

  @override
  void dispose() {
    emailAddressMobileFocusNode?.dispose();
    emailAddressMobileTextController?.dispose();

    passwordMobileFocusNode?.dispose();
    passwordMobileTextController?.dispose();
    passwordMobilePasswordVisibilityFocusNode.dispose();
  }
}
