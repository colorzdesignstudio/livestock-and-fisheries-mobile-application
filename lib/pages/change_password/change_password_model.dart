import '/flutter_flow/flutter_flow_util.dart';
import 'change_password_widget.dart' show ChangePasswordWidget;
import 'package:flutter/material.dart';

class ChangePasswordModel extends FlutterFlowModel<ChangePasswordWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // State field(s) for NewPasswordTextField widget.
  late FocusNode newPasswordTextFieldPasswordVisibilityFocusNode;
  FocusNode? newPasswordTextFieldFocusNode;
  TextEditingController? newPasswordTextFieldTextController;
  late bool newPasswordTextFieldVisibility;
  String? Function(BuildContext, String?)?
      newPasswordTextFieldTextControllerValidator;
  // State field(s) for ConfirmPasswordTextField widget.
  late FocusNode confirmPasswordTextFieldPasswordVisibilityFocusNode;
  FocusNode? confirmPasswordTextFieldFocusNode;
  TextEditingController? confirmPasswordTextFieldTextController;
  late bool confirmPasswordTextFieldVisibility;
  String? Function(BuildContext, String?)?
      confirmPasswordTextFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    newPasswordTextFieldPasswordVisibilityFocusNode = FocusNode();
    newPasswordTextFieldVisibility = false;
    confirmPasswordTextFieldPasswordVisibilityFocusNode = FocusNode();
    confirmPasswordTextFieldVisibility = false;
  }

  @override
  void dispose() {
    columnController?.dispose();
    newPasswordTextFieldFocusNode?.dispose();
    newPasswordTextFieldTextController?.dispose();
    newPasswordTextFieldPasswordVisibilityFocusNode.dispose();
    confirmPasswordTextFieldFocusNode?.dispose();
    confirmPasswordTextFieldTextController?.dispose();
    confirmPasswordTextFieldPasswordVisibilityFocusNode.dispose();
  }
}
