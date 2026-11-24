import '/flutter_flow/flutter_flow_util.dart';
import 'carousel_widget.dart' show CarouselWidget;
import 'package:flutter/material.dart';

class CarouselModel extends FlutterFlowModel<CarouselWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for ListViewCO widget.
  ScrollController? listViewCOScrollController;

  @override
  void initState(BuildContext context) {
    listViewCOScrollController = ScrollController();
  }

  @override
  void dispose() {
    listViewCOScrollController?.dispose();
  }
}
