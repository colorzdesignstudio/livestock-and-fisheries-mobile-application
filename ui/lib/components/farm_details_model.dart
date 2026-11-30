import '/flutter_flow/flutter_flow_util.dart';
import 'farm_details_widget.dart' show FarmDetailsWidget;
import 'package:flutter/material.dart';

class FarmDetailsModel extends FlutterFlowModel<FarmDetailsWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // State field(s) for Row widget.
  ScrollController? rowController;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    rowController = ScrollController();
  }

  @override
  void dispose() {
    columnController?.dispose();
    rowController?.dispose();
  }
}
