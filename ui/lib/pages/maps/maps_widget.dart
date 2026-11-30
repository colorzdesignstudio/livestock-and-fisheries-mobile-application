// Native builds use the eager implementation; web builds load it on demand.
export 'maps_widget_impl.dart'
    if (dart.library.js_interop) 'maps_widget_deferred.dart';
