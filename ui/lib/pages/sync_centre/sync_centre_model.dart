import '/components/nav_bar_widget.dart';
import '/components/stats_dashboard_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'sync_centre_widget.dart' show SyncCentreWidget;
import 'package:flutter/material.dart';

class SyncCentreModel extends FlutterFlowModel<SyncCentreWidget> {
  ///  Local state fields for this page.

  dynamic sampleData;

  List<dynamic> farms = [];
  void addToFarms(dynamic item) => farms.add(item);
  void removeFromFarms(dynamic item) => farms.remove(item);
  void removeAtIndexFromFarms(int index) => farms.removeAt(index);
  void insertAtIndexInFarms(int index, dynamic item) =>
      farms.insert(index, item);
  void updateFarmsAtIndex(int index, Function(dynamic) updateFn) =>
      farms[index] = updateFn(farms[index]);

  String currentTab = 'Pending';

  ///  State fields for stateful widgets in this page.

  // Model for statsDashboard component.
  late StatsDashboardModel statsDashboardModel;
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
    statsDashboardModel = createModel(context, () => StatsDashboardModel());
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    statsDashboardModel.dispose();
    tabBarController?.dispose();
    navBarModel.dispose();
  }
}
