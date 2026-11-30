import '/flutter_flow/deferred_page.dart';
import 'dart:js_interop';
import 'package:flutter/material.dart';
import 'maps_widget_impl.dart' deferred as implementation;
import 'maps_widget_route.dart' as _route;
export 'maps_model.dart';

@JS('window.location.reload')
external void _reloadApp();

final _loader = FFDeferredPageLoader(implementation.loadLibrary);

/// Loads this page's implementation on first visit in web builds.
class MapsWidget extends StatelessWidget {
  const MapsWidget({super.key});

  static String get routeName => _route.MapsWidgetRoute.routeName;
  static set routeName(String value) =>
      _route.MapsWidgetRoute.routeName = value;
  static String get routePath => _route.MapsWidgetRoute.routePath;
  static set routePath(String value) =>
      _route.MapsWidgetRoute.routePath = value;

  @override
  Widget build(BuildContext context) => FFDeferredPage(
        loader: _loader,
        reload: () => _reloadApp(),
        builder: (context) => implementation.MapsWidget(),
      );
}
