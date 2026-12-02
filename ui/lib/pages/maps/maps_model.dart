import '/backend/api_requests/api_calls.dart';
import '/components/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'maps_widget_impl.dart' as _implementation show MapsWidget;
import 'package:flutter/material.dart';

class MapsModel extends FlutterFlowModel<_implementation.MapsWidget> {
  ///  Local state fields for this page.

  double? latitude;

  double? longitude;

  bool search = false;

  String? currentLocation;

  int zoom = 17;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Get Coordinates Search)] action in Maps widget.
  ApiCallResponse? getCoordinates;
  // Stores action output result for [Backend Call - API (Get Coordinates Reverse)] action in Maps widget.
  ApiCallResponse? getCoordinatesReverse;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for navBar component.
  late NavBarModel navBarModel;
  // State field(s) for Latitude widget.
  FocusNode? latitudeFocusNode;
  TextEditingController? latitudeTextController;
  String? Function(BuildContext, String?)? latitudeTextControllerValidator;
  // State field(s) for Longitude widget.
  FocusNode? longitudeFocusNode;
  TextEditingController? longitudeTextController;
  String? Function(BuildContext, String?)? longitudeTextControllerValidator;
  // State field(s) for searchQuery widget.
  FocusNode? searchQueryFocusNode;
  TextEditingController? searchQueryTextController;
  String? Function(BuildContext, String?)? searchQueryTextControllerValidator;
  // Stores action output result for [Backend Call - API (Get Coordinates Search)] action in searchQuery widget.
  ApiCallResponse? getCoordinatesSearch;
  // Stores action output result for [Backend Call - API (Get Coordinates Search)] action in searchQuery widget.
  ApiCallResponse? getCoordinatesSearchFocus;
  // Stores action output result for [Backend Call - API (Get Coordinates Search)] action in searchQuery widget.
  ApiCallResponse? getCoordinatesSearchSubmit;

  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    navBarModel.dispose();
    latitudeFocusNode?.dispose();
    latitudeTextController?.dispose();

    longitudeFocusNode?.dispose();
    longitudeTextController?.dispose();

    searchQueryFocusNode?.dispose();
    searchQueryTextController?.dispose();
  }
}
