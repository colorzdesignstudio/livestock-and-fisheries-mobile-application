import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'verification_page_widget.dart' show VerificationPageWidget;
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class VerificationPageModel extends FlutterFlowModel<VerificationPageWidget> {
  ///  Local state fields for this page.

  bool keepLoggedIn = true;

  bool success = false;

  bool red = false;

  bool clicked = false;

  bool show = true;

  bool startTimer = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Get Coordinates Reverse)] action in verificationPage widget.
  ApiCallResponse? getCoordinates;
  // State field(s) for Column widget.
  ScrollController? columnController;
  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;
  // Stores action output result for [Backend Call - API (Verify OTP)] action in submit widget.
  ApiCallResponse? verifyAPI;
  // Stores action output result for [Backend Call - API (CSRF Token)] action in submit widget.
  ApiCallResponse? apiCSRF;
  AudioPlayer? soundPlayer;
  // Stores action output result for [Backend Call - API (Get Farmers)] action in submit widget.
  ApiCallResponse? apiFarmers;
  // Stores action output result for [Backend Call - API (Resend OTP)] action in Button widget.
  ApiCallResponse? apiResult1l9;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    pinCodeController = TextEditingController();
  }

  @override
  void dispose() {
    columnController?.dispose();
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();
  }
}
