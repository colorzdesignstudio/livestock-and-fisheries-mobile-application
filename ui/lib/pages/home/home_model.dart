import '/backend/api_requests/api_calls.dart';
import '/components/main_menu_widget.dart';
import '/components/nav_bar_widget.dart';
import '/components/recent_geo_reports_widget.dart';
import '/components/stats_dashboard2_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'home_widget.dart' show HomeWidget;
import 'package:flutter/material.dart';

class HomeModel extends FlutterFlowModel<HomeWidget> {
  ///  Local state fields for this page.

  List<dynamic> recentGeoUpdates = [];
  void addToRecentGeoUpdates(dynamic item) => recentGeoUpdates.add(item);
  void removeFromRecentGeoUpdates(dynamic item) =>
      recentGeoUpdates.remove(item);
  void removeAtIndexFromRecentGeoUpdates(int index) =>
      recentGeoUpdates.removeAt(index);
  void insertAtIndexInRecentGeoUpdates(int index, dynamic item) =>
      recentGeoUpdates.insert(index, item);
  void updateRecentGeoUpdatesAtIndex(int index, Function(dynamic) updateFn) =>
      recentGeoUpdates[index] = updateFn(recentGeoUpdates[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Get Districts within a province)] action in Home widget.
  ApiCallResponse? apiDistricts;
  // Stores action output result for [Custom Action - generateBatchID] action in Home widget.
  String? generateBatchIDLoad;
  // Stores action output result for [Custom Action - getOrCreateDeviceID] action in Home widget.
  String? generateDeviceIDLoad;
  // Stores action output result for [Backend Call - API (Add Farmers BULK)] action in Home widget.
  ApiCallResponse? apiAddFarmersLoad;
  // Stores action output result for [Backend Call - API (Get Farmers)] action in Home widget.
  ApiCallResponse? getFarmersLoad;
  // Stores action output result for [Custom Action - generateBatchID] action in Home widget.
  String? generateBatchID;
  // Stores action output result for [Custom Action - getOrCreateDeviceID] action in Home widget.
  String? generateDeviceID;
  // Stores action output result for [Backend Call - API (Add Farmers BULK)] action in Home widget.
  ApiCallResponse? apiAddFarmers;
  // Stores action output result for [Backend Call - API (Get Farmers)] action in Home widget.
  ApiCallResponse? getFarmers;
  // State field(s) for Column widget.
  ScrollController? columnScrollController;
  // Model for statsDashboard2 component.
  late StatsDashboard2Model statsDashboard2Model;
  // Model for mainMenu component.
  late MainMenuModel mainMenuModel;
  // Model for recentGeoReports.
  late RecentGeoReportsModel recentGeoReportsModel;
  // Model for navBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    columnScrollController = ScrollController();
    statsDashboard2Model = createModel(context, () => StatsDashboard2Model());
    mainMenuModel = createModel(context, () => MainMenuModel());
    recentGeoReportsModel = createModel(context, () => RecentGeoReportsModel());
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    columnScrollController?.dispose();
    statsDashboard2Model.dispose();
    mainMenuModel.dispose();
    recentGeoReportsModel.dispose();
    navBarModel.dispose();
  }
}
