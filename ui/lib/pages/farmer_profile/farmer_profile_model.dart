import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'farmer_profile_widget_impl.dart' as _implementation
    show FarmerProfileWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class FarmerProfileModel
    extends FlutterFlowModel<_implementation.FarmerProfileWidget> {
  ///  Local state fields for this page.

  String? firstName;

  String? middleName;

  String? surname;

  String? nrc;

  String? phone;

  String? houseHoldName;

  String? email;

  String? gender;

  String? farmerType;

  String? village;

  String? farmerGroup;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - API (Edit Farmer)] action in IconButton widget.
  ApiCallResponse? editFarmer;
  // State field(s) for newFarmerFirstName widget.
  FocusNode? newFarmerFirstNameFocusNode;
  TextEditingController? newFarmerFirstNameTextController;
  String? Function(BuildContext, String?)?
      newFarmerFirstNameTextControllerValidator;
  String? _newFarmerFirstNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '30zbhdzt' /* Enter first name */,
      );
    }

    return null;
  }

  // State field(s) for newFarmerMiddleName widget.
  FocusNode? newFarmerMiddleNameFocusNode;
  TextEditingController? newFarmerMiddleNameTextController;
  String? Function(BuildContext, String?)?
      newFarmerMiddleNameTextControllerValidator;
  // State field(s) for newFarmerSurname widget.
  FocusNode? newFarmerSurnameFocusNode;
  TextEditingController? newFarmerSurnameTextController;
  String? Function(BuildContext, String?)?
      newFarmerSurnameTextControllerValidator;
  String? _newFarmerSurnameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'nzpiqyx3' /* Enter surname */,
      );
    }

    return null;
  }

  // State field(s) for newFarmerNrc widget.
  FocusNode? newFarmerNrcFocusNode;
  TextEditingController? newFarmerNrcTextController;
  late MaskTextInputFormatter newFarmerNrcMask;
  String? Function(BuildContext, String?)? newFarmerNrcTextControllerValidator;
  String? _newFarmerNrcTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'wjqc1zkh' /* Enter NRC number */,
      );
    }

    return null;
  }

  // State field(s) for newFarmerPhone widget.
  FocusNode? newFarmerPhoneFocusNode;
  TextEditingController? newFarmerPhoneTextController;
  late MaskTextInputFormatter newFarmerPhoneMask;
  String? Function(BuildContext, String?)?
      newFarmerPhoneTextControllerValidator;
  String? _newFarmerPhoneTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'irh4b9ie' /* Enter mobile number */,
      );
    }

    return null;
  }

  // State field(s) for newFarmerHouseholdHead widget.
  FocusNode? newFarmerHouseholdHeadFocusNode;
  TextEditingController? newFarmerHouseholdHeadTextController;
  String? Function(BuildContext, String?)?
      newFarmerHouseholdHeadTextControllerValidator;
  // State field(s) for newFarmerEmail widget.
  FocusNode? newFarmerEmailFocusNode;
  TextEditingController? newFarmerEmailTextController;
  String? Function(BuildContext, String?)?
      newFarmerEmailTextControllerValidator;
  // State field(s) for gender widget.
  FocusNode? genderFocusNode;
  TextEditingController? genderTextController;
  String? Function(BuildContext, String?)? genderTextControllerValidator;
  // State field(s) for type widget.
  FocusNode? typeFocusNode;
  TextEditingController? typeTextController;
  String? Function(BuildContext, String?)? typeTextControllerValidator;
  // State field(s) for newFarmerVillage widget.
  FocusNode? newFarmerVillageFocusNode;
  TextEditingController? newFarmerVillageTextController;
  String? Function(BuildContext, String?)?
      newFarmerVillageTextControllerValidator;
  String? _newFarmerVillageTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'qpqvmi9u' /* Enter village */,
      );
    }

    return null;
  }

  // State field(s) for newFarmerGroup widget.
  FocusNode? newFarmerGroupFocusNode;
  TextEditingController? newFarmerGroupTextController;
  String? Function(BuildContext, String?)?
      newFarmerGroupTextControllerValidator;

  @override
  void initState(BuildContext context) {
    newFarmerFirstNameTextControllerValidator =
        _newFarmerFirstNameTextControllerValidator;
    newFarmerSurnameTextControllerValidator =
        _newFarmerSurnameTextControllerValidator;
    newFarmerNrcTextControllerValidator = _newFarmerNrcTextControllerValidator;
    newFarmerPhoneTextControllerValidator =
        _newFarmerPhoneTextControllerValidator;
    newFarmerVillageTextControllerValidator =
        _newFarmerVillageTextControllerValidator;
  }

  @override
  void dispose() {
    newFarmerFirstNameFocusNode?.dispose();
    newFarmerFirstNameTextController?.dispose();

    newFarmerMiddleNameFocusNode?.dispose();
    newFarmerMiddleNameTextController?.dispose();

    newFarmerSurnameFocusNode?.dispose();
    newFarmerSurnameTextController?.dispose();

    newFarmerNrcFocusNode?.dispose();
    newFarmerNrcTextController?.dispose();

    newFarmerPhoneFocusNode?.dispose();
    newFarmerPhoneTextController?.dispose();

    newFarmerHouseholdHeadFocusNode?.dispose();
    newFarmerHouseholdHeadTextController?.dispose();

    newFarmerEmailFocusNode?.dispose();
    newFarmerEmailTextController?.dispose();

    genderFocusNode?.dispose();
    genderTextController?.dispose();

    typeFocusNode?.dispose();
    typeTextController?.dispose();

    newFarmerVillageFocusNode?.dispose();
    newFarmerVillageTextController?.dispose();

    newFarmerGroupFocusNode?.dispose();
    newFarmerGroupTextController?.dispose();
  }
}
