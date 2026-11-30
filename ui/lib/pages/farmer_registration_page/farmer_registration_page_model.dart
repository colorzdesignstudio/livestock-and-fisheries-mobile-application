import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'farmer_registration_page_widget.dart' show FarmerRegistrationPageWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class FarmerRegistrationPageModel
    extends FlutterFlowModel<FarmerRegistrationPageWidget> {
  ///  Local state fields for this page.

  bool? phoneSearchEnabled = false;

  bool? registrationOpen = false;

  bool? lookupTried = false;

  bool? lookingUp = false;

  bool? draftSaved = false;

  bool? male = true;

  String? lookupMode = 'NRC';

  String? normalizedNrc;

  String? normalizedPhone;

  bool farmerFound = false;

  bool consent = false;

  DateTime? dateOfBirth;

  int? provinceID;

  List<int> districtIDs = [];
  void addToDistrictIDs(int item) => districtIDs.add(item);
  void removeFromDistrictIDs(int item) => districtIDs.remove(item);
  void removeAtIndexFromDistrictIDs(int index) => districtIDs.removeAt(index);
  void insertAtIndexInDistrictIDs(int index, int item) =>
      districtIDs.insert(index, item);
  void updateDistrictIDsAtIndex(int index, Function(int) updateFn) =>
      districtIDs[index] = updateFn(districtIDs[index]);

  List<String> districtNames = [];
  void addToDistrictNames(String item) => districtNames.add(item);
  void removeFromDistrictNames(String item) => districtNames.remove(item);
  void removeAtIndexFromDistrictNames(int index) =>
      districtNames.removeAt(index);
  void insertAtIndexInDistrictNames(int index, String item) =>
      districtNames.insert(index, item);
  void updateDistrictNamesAtIndex(int index, Function(String) updateFn) =>
      districtNames[index] = updateFn(districtNames[index]);

  int? districtID;

  dynamic sampleData;

  String? outcome;

  List<dynamic> livestock = [];
  void addToLivestock(dynamic item) => livestock.add(item);
  void removeFromLivestock(dynamic item) => livestock.remove(item);
  void removeAtIndexFromLivestock(int index) => livestock.removeAt(index);
  void insertAtIndexInLivestock(int index, dynamic item) =>
      livestock.insert(index, item);
  void updateLivestockAtIndex(int index, Function(dynamic) updateFn) =>
      livestock[index] = updateFn(livestock[index]);

  String? uuid;

  int? vetCampID;

  int? wardID = 123;

  int? agriBlockID;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Column widget.
  ScrollController? columnScrollController;
  // State field(s) for lookupNrc widget.
  FocusNode? lookupNrcFocusNode;
  TextEditingController? lookupNrcTextController;
  late MaskTextInputFormatter lookupNrcMask;
  String? Function(BuildContext, String?)? lookupNrcTextControllerValidator;
  // State field(s) for lookupPhone widget.
  FocusNode? lookupPhoneFocusNode;
  TextEditingController? lookupPhoneTextController;
  late MaskTextInputFormatter lookupPhoneMask;
  String? Function(BuildContext, String?)? lookupPhoneTextControllerValidator;
  // Stores action output result for [Backend Call - API (Get Farmers Lookup)] action in Button widget.
  ApiCallResponse? nrcLookup;
  // Stores action output result for [Custom Action - findSavedFarmerByNrcAndPhone] action in Button widget.
  bool? findSavedFarmersOffline;
  // Stores action output result for [Backend Call - API (Get Farmers Lookup)] action in Button widget.
  ApiCallResponse? phoneLookup;
  // Stores action output result for [Custom Action - findSavedFarmerByNrcAndPhone] action in Button widget.
  bool? findSavedFarmersOfflinePhone;
  // State field(s) for newFarmerNrc widget.
  FocusNode? newFarmerNrcFocusNode;
  TextEditingController? newFarmerNrcTextController;
  late MaskTextInputFormatter newFarmerNrcMask;
  String? Function(BuildContext, String?)? newFarmerNrcTextControllerValidator;
  String? _newFarmerNrcTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '361312of' /* Enter NRC number */,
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
        'wnjsh7no' /* Enter mobile number */,
      );
    }

    return null;
  }

  // State field(s) for newFarmerFirstName widget.
  FocusNode? newFarmerFirstNameFocusNode;
  TextEditingController? newFarmerFirstNameTextController;
  String? Function(BuildContext, String?)?
      newFarmerFirstNameTextControllerValidator;
  String? _newFarmerFirstNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ud4klf63' /* Enter first name */,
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
        '5zh4vfw8' /* Enter surname */,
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
  // State field(s) for RadioGroup widget.
  FormFieldController<String>? radioGroupValueController;
  DateTime? datePicked;
  // State field(s) for newFarmerType widget.
  String? newFarmerTypeValue;
  FormFieldController<String>? newFarmerTypeValueController;
  // State field(s) for newFarmerAgeGroup widget.
  String? newFarmerAgeGroupValue;
  FormFieldController<String>? newFarmerAgeGroupValueController;
  // State field(s) for newFarmerNumber widget.
  FocusNode? newFarmerNumberFocusNode;
  TextEditingController? newFarmerNumberTextController;
  String? Function(BuildContext, String?)?
      newFarmerNumberTextControllerValidator;
  // State field(s) for newFarmerVillage widget.
  FocusNode? newFarmerVillageFocusNode;
  TextEditingController? newFarmerVillageTextController;
  String? Function(BuildContext, String?)?
      newFarmerVillageTextControllerValidator;
  String? _newFarmerVillageTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '7r7lvst1' /* Enter village */,
      );
    }

    return null;
  }

  // State field(s) for newFarmerGroup widget.
  FocusNode? newFarmerGroupFocusNode;
  TextEditingController? newFarmerGroupTextController;
  String? Function(BuildContext, String?)?
      newFarmerGroupTextControllerValidator;
  // State field(s) for newFarmerWard widget.
  int? newFarmerWardValue;
  FormFieldController<int>? newFarmerWardValueController;
  // State field(s) for newFarmerVetCamp widget.
  int? newFarmerVetCampValue;
  FormFieldController<int>? newFarmerVetCampValueController;
  // State field(s) for newFarmName widget.
  FocusNode? newFarmNameFocusNode;
  TextEditingController? newFarmNameTextController;
  String? Function(BuildContext, String?)? newFarmNameTextControllerValidator;
  String? _newFarmNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'vcxcbqyo' /* Enter farm name */,
      );
    }

    return null;
  }

  // State field(s) for newFarmVillage widget.
  FocusNode? newFarmVillageFocusNode;
  TextEditingController? newFarmVillageTextController;
  String? Function(BuildContext, String?)?
      newFarmVillageTextControllerValidator;
  String? _newFarmVillageTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'lzhvx2t7' /* Enter farm village */,
      );
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (Get Coordinates Reverse)] action in Button widget.
  ApiCallResponse? getCoordinates;
  // State field(s) for newFarmLatitude widget.
  FocusNode? newFarmLatitudeFocusNode;
  TextEditingController? newFarmLatitudeTextController;
  String? Function(BuildContext, String?)?
      newFarmLatitudeTextControllerValidator;
  String? _newFarmLatitudeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'bojmqq9t' /* Enter farm latitude */,
      );
    }

    return null;
  }

  // State field(s) for newFarmLongitude widget.
  FocusNode? newFarmLongitudeFocusNode;
  TextEditingController? newFarmLongitudeTextController;
  String? Function(BuildContext, String?)?
      newFarmLongitudeTextControllerValidator;
  String? _newFarmLongitudeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '68a44if9' /* Enter farm longitude */,
      );
    }

    return null;
  }

  // State field(s) for newFarmLocationDescription widget.
  FocusNode? newFarmLocationDescriptionFocusNode;
  TextEditingController? newFarmLocationDescriptionTextController;
  String? Function(BuildContext, String?)?
      newFarmLocationDescriptionTextControllerValidator;
  // State field(s) for livestockTypeDrop widget.
  String? livestockTypeDropValue;
  FormFieldController<String>? livestockTypeDropValueController;
  // State field(s) for CountController widget.
  int? countControllerValue;
  // State field(s) for Row widget.
  ScrollController? rowController;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;

  @override
  void initState(BuildContext context) {
    columnScrollController = ScrollController();
    newFarmerNrcTextControllerValidator = _newFarmerNrcTextControllerValidator;
    newFarmerPhoneTextControllerValidator =
        _newFarmerPhoneTextControllerValidator;
    newFarmerFirstNameTextControllerValidator =
        _newFarmerFirstNameTextControllerValidator;
    newFarmerSurnameTextControllerValidator =
        _newFarmerSurnameTextControllerValidator;
    newFarmerVillageTextControllerValidator =
        _newFarmerVillageTextControllerValidator;
    newFarmNameTextControllerValidator = _newFarmNameTextControllerValidator;
    newFarmVillageTextControllerValidator =
        _newFarmVillageTextControllerValidator;
    newFarmLatitudeTextControllerValidator =
        _newFarmLatitudeTextControllerValidator;
    newFarmLongitudeTextControllerValidator =
        _newFarmLongitudeTextControllerValidator;
    rowController = ScrollController();
  }

  @override
  void dispose() {
    columnScrollController?.dispose();
    lookupNrcFocusNode?.dispose();
    lookupNrcTextController?.dispose();

    lookupPhoneFocusNode?.dispose();
    lookupPhoneTextController?.dispose();

    newFarmerNrcFocusNode?.dispose();
    newFarmerNrcTextController?.dispose();

    newFarmerPhoneFocusNode?.dispose();
    newFarmerPhoneTextController?.dispose();

    newFarmerFirstNameFocusNode?.dispose();
    newFarmerFirstNameTextController?.dispose();

    newFarmerMiddleNameFocusNode?.dispose();
    newFarmerMiddleNameTextController?.dispose();

    newFarmerSurnameFocusNode?.dispose();
    newFarmerSurnameTextController?.dispose();

    newFarmerHouseholdHeadFocusNode?.dispose();
    newFarmerHouseholdHeadTextController?.dispose();

    newFarmerEmailFocusNode?.dispose();
    newFarmerEmailTextController?.dispose();

    newFarmerNumberFocusNode?.dispose();
    newFarmerNumberTextController?.dispose();

    newFarmerVillageFocusNode?.dispose();
    newFarmerVillageTextController?.dispose();

    newFarmerGroupFocusNode?.dispose();
    newFarmerGroupTextController?.dispose();

    newFarmNameFocusNode?.dispose();
    newFarmNameTextController?.dispose();

    newFarmVillageFocusNode?.dispose();
    newFarmVillageTextController?.dispose();

    newFarmLatitudeFocusNode?.dispose();
    newFarmLatitudeTextController?.dispose();

    newFarmLongitudeFocusNode?.dispose();
    newFarmLongitudeTextController?.dispose();

    newFarmLocationDescriptionFocusNode?.dispose();
    newFarmLocationDescriptionTextController?.dispose();

    rowController?.dispose();
  }

  /// Additional helper methods.
  String? get radioGroupValue => radioGroupValueController?.value;
}
