import '/flutter_flow/flutter_flow_util.dart';
import 'stats_dashboard_widget.dart' show StatsDashboardWidget;
import 'package:flutter/material.dart';

class StatsDashboardModel extends FlutterFlowModel<StatsDashboardWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for topStats widget.
  ScrollController? topStatsScrollController;

  @override
  void initState(BuildContext context) {
    topStatsScrollController = ScrollController();
  }

  @override
  void dispose() {
    topStatsScrollController?.dispose();
  }
}
