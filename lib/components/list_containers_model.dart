import '/flutter_flow/flutter_flow_util.dart';
import 'list_containers_widget.dart' show ListContainersWidget;
import 'package:flutter/material.dart';

class ListContainersModel extends FlutterFlowModel<ListContainersWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Row widget.
  ScrollController? rowController;

  @override
  void initState(BuildContext context) {
    rowController = ScrollController();
  }

  @override
  void dispose() {
    rowController?.dispose();
  }
}
