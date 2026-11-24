import '/flutter_flow/flutter_flow_util.dart';
import 'detail_two_widget.dart' show DetailTwoWidget;
import 'package:flutter/material.dart';

class DetailTwoModel extends FlutterFlowModel<DetailTwoWidget> {
  ///  Local state fields for this page.

  bool liked = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
  }

  @override
  void dispose() {
    columnController?.dispose();
  }
}
