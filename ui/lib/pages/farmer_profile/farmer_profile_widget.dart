// Native builds use the eager implementation; web builds load it on demand.
export 'farmer_profile_widget_impl.dart'
    if (dart.library.js_interop) 'farmer_profile_widget_deferred.dart';
