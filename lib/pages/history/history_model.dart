import '/components/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'history_widget.dart' show HistoryWidget;
import 'package:flutter/material.dart';

class HistoryModel extends FlutterFlowModel<HistoryWidget> {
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

  List<dynamic> farms = [];
  void addToFarms(dynamic item) => farms.add(item);
  void removeFromFarms(dynamic item) => farms.remove(item);
  void removeAtIndexFromFarms(int index) => farms.removeAt(index);
  void insertAtIndexInFarms(int index, dynamic item) =>
      farms.insert(index, item);
  void updateFarmsAtIndex(int index, Function(dynamic) updateFn) =>
      farms[index] = updateFn(farms[index]);

  String? outcome;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for navBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    navBarModel.dispose();
  }
}
