import '/flutter_flow/deferred_page.dart';
import 'dart:js_interop';
import 'package:flutter/material.dart';
import 'farmer_profile_widget_impl.dart' deferred as implementation;
import 'farmer_profile_widget_route.dart' as _route;
export 'farmer_profile_model.dart';

@JS('window.location.reload')
external void _reloadApp();

final _loader = FFDeferredPageLoader(implementation.loadLibrary);

/// Loads this page's implementation on first visit in web builds.
class FarmerProfileWidget extends StatelessWidget {
  const FarmerProfileWidget({
    super.key,
    required this.farmerInformation,
  });

  final dynamic farmerInformation;
  static String get routeName => _route.FarmerProfileWidgetRoute.routeName;
  static set routeName(String value) =>
      _route.FarmerProfileWidgetRoute.routeName = value;
  static String get routePath => _route.FarmerProfileWidgetRoute.routePath;
  static set routePath(String value) =>
      _route.FarmerProfileWidgetRoute.routePath = value;

  @override
  Widget build(BuildContext context) => FFDeferredPage(
        loader: _loader,
        reload: () => _reloadApp(),
        builder: (context) => implementation.FarmerProfileWidget(
          farmerInformation: farmerInformation,
        ),
      );
}
