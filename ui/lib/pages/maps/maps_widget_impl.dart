import '/auth/custom_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/components/nav_bar_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_static_map.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/permissions_util.dart';
import 'maps_widget_route.dart' as _route;
import 'package:mapbox_search/mapbox_search.dart' as mapbox;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'maps_model.dart';
export 'maps_model.dart';

/// mapPage
class MapsWidget extends StatefulWidget {
  const MapsWidget({super.key});

  static String get routeName => _route.MapsWidgetRoute.routeName;
  static set routeName(String value) =>
      _route.MapsWidgetRoute.routeName = value;
  static String get routePath => _route.MapsWidgetRoute.routePath;
  static set routePath(String value) =>
      _route.MapsWidgetRoute.routePath = value;

  @override
  State<MapsWidget> createState() => _MapsWidgetState();
}

class _MapsWidgetState extends State<MapsWidget> with TickerProviderStateMixin {
  late MapsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MapsModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      currentUserLocationValue =
          await getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0));
      FFAppState().currentPage = 'Maps';
      safeSetState(() {});
      if (FFAppState().isConnected) {
        _model.getCoordinates = await GetCoordinatesSearchCall.call(
          q: valueOrDefault<String>(
            FFAppState().myProvince,
            'Zambia',
          ),
        );

        _model.latitude =
            functions.jsonStringToDouble(GetCoordinatesSearchCall.latitude(
          (_model.getCoordinates?.jsonBody ?? ''),
        )!);
        _model.longitude =
            functions.jsonStringToDouble(GetCoordinatesSearchCall.longitude(
          (_model.getCoordinates?.jsonBody ?? ''),
        )!);
        safeSetState(() {});
        if (await getPermissionStatus(locationPermission)) {
          await requestPermission(locationPermission);
          if (await getPermissionStatus(locationPermission)) {
            _model.getCoordinatesReverse = await GetCoordinatesReverseCall.call(
              latitude: functions
                  .getLatitudeAsDouble(currentUserLocationValue!)
                  .toString(),
              longitude: functions
                  .getLongitudeAsDouble(currentUserLocationValue!)
                  .toString(),
            );

            if ((_model.getCoordinatesReverse?.succeeded ?? true)) {
              _model.latitude = functions
                  .jsonStringToDouble(GetCoordinatesReverseCall.latitude(
                (_model.getCoordinatesReverse?.jsonBody ?? ''),
              )!);
              _model.longitude = functions
                  .jsonStringToDouble(GetCoordinatesReverseCall.longitude(
                (_model.getCoordinatesReverse?.jsonBody ?? ''),
              )!);
              safeSetState(() {});
            } else {
              _model.latitude = -15.4167;
              _model.longitude = 28.2833;
              safeSetState(() {});
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Unfortunately. we cannot pinpoint your current location.',
                    style: TextStyle(
                      fontFamily: 'Helvetica Display Now',
                      color: FlutterFlowTheme.of(context).primaryText,
                      fontSize: 14.0,
                    ),
                  ),
                  duration: Duration(milliseconds: 2000),
                  backgroundColor: FlutterFlowTheme.of(context).grey,
                ),
              );
            }
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'You must grant this app permissions to use location services.',
                  style: TextStyle(
                    fontFamily: 'Helvetica Display Now',
                    color: FlutterFlowTheme.of(context).primaryText,
                    fontSize: 14.0,
                  ),
                ),
                duration: Duration(milliseconds: 2000),
                backgroundColor: FlutterFlowTheme.of(context).grey,
              ),
            );
          }
        }
      } else {
        _model.latitude = -15.4167;
        _model.longitude = 28.2833;
        safeSetState(() {});
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'You must have an active internet connection.',
              style: TextStyle(
                fontFamily: 'Helvetica Display Now',
                color: FlutterFlowTheme.of(context).primaryText,
                fontSize: 14.0,
              ),
            ),
            duration: Duration(milliseconds: 2000),
            backgroundColor: FlutterFlowTheme.of(context).grey,
          ),
        );
      }
    });

    _model.tabBarController = TabController(
      vsync: this,
      length: 2,
      initialIndex: 0,
    )..addListener(() => safeSetState(() {}));

    _model.latitudeTextController ??=
        TextEditingController(text: FFAppState().latitude);
    _model.latitudeFocusNode ??= FocusNode();
    _model.latitudeFocusNode!.addListener(
      () async {
        _model.latitude = double.tryParse(_model.latitudeTextController.text);
        safeSetState(() {});
      },
    );
    _model.longitudeTextController ??=
        TextEditingController(text: FFAppState().longitude);
    _model.longitudeFocusNode ??= FocusNode();
    _model.longitudeFocusNode!.addListener(
      () async {
        _model.longitude = double.tryParse(_model.longitudeTextController.text);
        safeSetState(() {});
      },
    );
    _model.searchQueryTextController ??= TextEditingController();
    _model.searchQueryFocusNode ??= FocusNode();
    _model.searchQueryFocusNode!.addListener(
      () async {
        _model.getCoordinatesSearchFocus = await GetCoordinatesSearchCall.call(
          q: _model.searchQueryTextController.text,
        );

        if ((_model.getCoordinatesSearchFocus?.succeeded ?? true)) {
          _model.latitude =
              functions.jsonStringToDouble(GetCoordinatesSearchCall.latitude(
            (_model.getCoordinatesSearchFocus?.jsonBody ?? ''),
          )!);
          _model.longitude =
              functions.jsonStringToDouble(GetCoordinatesSearchCall.longitude(
            (_model.getCoordinatesSearchFocus?.jsonBody ?? ''),
          )!);
          safeSetState(() {});
          safeSetState(() {
            _model.latitudeTextController?.text = _model.latitude!.toString();
          });
          safeSetState(() {
            _model.longitudeTextController?.text = _model.longitude!.toString();
          });
        }

        safeSetState(() {});
      },
    );
    animationsMap.addAll({
      'rowOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 400.0.ms,
            duration: 1200.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 400.0.ms,
            duration: 1200.0.ms,
            begin: Offset(0.0, -40.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'rowOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 400.0.ms,
            duration: 1200.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 400.0.ms,
            duration: 1200.0.ms,
            begin: Offset(0.0, -40.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(60.0),
          child: AppBar(
            backgroundColor: FlutterFlowTheme.of(context).primaryText,
            iconTheme: IconThemeData(color: FlutterFlowTheme.of(context).white),
            automaticallyImplyLeading: false,
            leading: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: (FFMainAxisAlignment.center).flutterValue,
              children: [
                if (_model.search)
                  FlutterFlowIconButton(
                    borderRadius: 8.0,
                    buttonSize: 59.1,
                    icon: Icon(
                      Icons.search,
                      color: FlutterFlowTheme.of(context).info,
                      size: 22.0,
                    ),
                    onPressed: () async {
                      _model.search = false;
                      safeSetState(() {});
                    },
                  ),
                if (!_model.search)
                  FlutterFlowIconButton(
                    borderRadius: 8.0,
                    buttonSize: 59.1,
                    icon: Icon(
                      Icons.map,
                      color: FlutterFlowTheme.of(context).info,
                      size: 20.0,
                    ),
                    onPressed: () async {
                      _model.search = true;
                      safeSetState(() {});
                    },
                  ),
              ],
            ),
            title: Text(
              FFLocalizations.of(context).getText(
                'rn7pq4r0' /* Maps */,
              ),
              style: FlutterFlowTheme.of(context).titleLarge.override(
                    fontFamily: 'Helvetica Display Now',
                    color: FlutterFlowTheme.of(context).white,
                    fontSize: 20.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            actions: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 14.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Container(
                      height: 30.0,
                      decoration: BoxDecoration(
                        color: FFAppState().isConnected
                            ? FlutterFlowTheme.of(context).online
                            : FlutterFlowTheme.of(context).red2,
                        borderRadius: BorderRadius.circular(80.0),
                        border: Border.all(
                          color: FFAppState().isConnected
                              ? FlutterFlowTheme.of(context).primary
                              : FlutterFlowTheme.of(context).red1,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            10.0, 0.0, 10.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.center).flutterValue,
                          children: [
                            Expanded(
                              child: Text(
                                valueOrDefault<String>(
                                  FFAppState().isConnected
                                      ? 'Online'
                                      : 'Offline',
                                  'Offline',
                                ),
                                maxLines: 1,
                                style: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      fontFamily: 'Helvetica Display Now',
                                      color: FFAppState().isConnected
                                          ? FlutterFlowTheme.of(context)
                                              .secondary
                                          : FlutterFlowTheme.of(context).red1,
                                      fontSize: 13.0,
                                      letterSpacing: 0.6,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            centerTitle: true,
            elevation: 2.0,
          ),
        ),
        body: SafeArea(
          top: true,
          child: Container(
            width: MediaQuery.sizeOf(context).width,
            height: MediaQuery.sizeOf(context).height,
            child: Stack(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                  crossAxisAlignment:
                      (FFCrossAxisAlignment.center).flutterValue,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment:
                          (FFMainAxisAlignment.start).flutterValue,
                      crossAxisAlignment:
                          (FFCrossAxisAlignment.center).flutterValue,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Expanded(
                          flex: 5,
                          child: Container(
                            width: 44.0,
                            height: 4.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).primary,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            width: 10.0,
                            height: 4.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).red1,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 4.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).primaryText,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            width: 10.0,
                            height: 4.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).tertiary,
                            ),
                          ),
                        ),
                      ].divide(SizedBox(width: 0.0)),
                    ),
                    Expanded(
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 6.0, 0.0, 0.0),
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment(0.0, 0),
                              child: TabBar(
                                labelColor:
                                    FlutterFlowTheme.of(context).primaryText,
                                unselectedLabelColor:
                                    FlutterFlowTheme.of(context).secondaryText,
                                labelStyle: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .override(
                                      fontFamily: 'Helvetica Display Now',
                                      letterSpacing: 0.4,
                                      fontWeight: FontWeight.w500,
                                    ),
                                unselectedLabelStyle:
                                    FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .override(
                                          fontFamily: 'Helvetica Display Now',
                                          letterSpacing: 0.4,
                                          fontWeight: FontWeight.normal,
                                        ),
                                indicatorColor:
                                    FlutterFlowTheme.of(context).primary,
                                indicatorWeight: 2.5,
                                tabs: [
                                  Tab(
                                    text: FFLocalizations.of(context).getText(
                                      '7o0omszv' /* Satelite */,
                                    ),
                                    iconMargin: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 4.0, 0.0),
                                  ),
                                  Tab(
                                    text: FFLocalizations.of(context).getText(
                                      'sqn1j8dn' /* Outdoor */,
                                    ),
                                  ),
                                ],
                                controller: _model.tabBarController,
                                onTap: (i) async {
                                  [() async {}, () async {}][i]();
                                },
                              ),
                            ),
                            Expanded(
                              child: TabBarView(
                                controller: _model.tabBarController,
                                children: [
                                  KeepAliveWidgetWrapper(
                                    builder: (context) => Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  child: FlutterFlowStaticMap(
                                                    location: functions
                                                        .convertToLatLng(
                                                            _model.latitude,
                                                            _model.longitude),
                                                    apiKey:
                                                        'pk.eyJ1IjoiY29sb3J6MTIzIiwiYSI6ImNtM3k1a3NndjFqcHYyanM5bzk5dDB3NnkifQ.yq5pXsnOneMNIqse800SvA',
                                                    style: mapbox.MapBoxStyle
                                                        .Satellite_Street_V11,
                                                    width: double.infinity,
                                                    height: double.infinity,
                                                    fit: BoxFit.cover,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            0.0),
                                                    markerColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .info,
                                                    zoom: valueOrDefault<int>(
                                                      _model.zoom,
                                                      17,
                                                    ),
                                                    tilt: 0,
                                                    rotation: 0,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ].addToEnd(SizedBox(height: 24.0)),
                                    ),
                                  ),
                                  KeepAliveWidgetWrapper(
                                    builder: (context) => Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(),
                                                  child: FlutterFlowStaticMap(
                                                    location: functions
                                                        .convertToLatLng(
                                                            _model.latitude,
                                                            _model.longitude),
                                                    apiKey:
                                                        'pk.eyJ1IjoiY29sb3J6MTIzIiwiYSI6ImNtM3k1a3NndjFqcHYyanM5bzk5dDB3NnkifQ.yq5pXsnOneMNIqse800SvA',
                                                    style: mapbox
                                                        .MapBoxStyle.Streets,
                                                    width: double.infinity,
                                                    height: double.infinity,
                                                    fit: BoxFit.cover,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            0.0),
                                                    markerColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .info,
                                                    zoom: valueOrDefault<int>(
                                                      _model.zoom,
                                                      17,
                                                    ),
                                                    tilt: 0,
                                                    rotation: 0,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ].addToEnd(SizedBox(height: 24.0)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(6.0, 0.0, 6.0, 6.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: wrapWithModel(
                            model: _model.navBarModel,
                            updateCallback: () => safeSetState(() {}),
                            updateOnChange: true,
                            child: NavBarWidget(
                              currentPage: FFAppState().currentPage,
                              sync: () async {},
                            ),
                          ),
                        ),
                      ].divide(SizedBox(width: 8.0)),
                    ),
                  ),
                ),
                if (!_model.search)
                  Align(
                    alignment: AlignmentDirectional(0.0, -1.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(12.0, 70.0, 12.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Material(
                              color: Colors.transparent,
                              elevation: 1.5,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                child: TextFormField(
                                  controller: _model.latitudeTextController,
                                  focusNode: _model.latitudeFocusNode,
                                  onChanged: (_) => EasyDebounce.debounce(
                                    '_model.latitudeTextController',
                                    Duration(milliseconds: 500),
                                    () async {
                                      _model.latitude = double.tryParse(
                                          _model.latitudeTextController.text);
                                      safeSetState(() {});
                                    },
                                  ),
                                  onFieldSubmitted: (_) async {
                                    _model.latitude = double.tryParse(
                                        _model.latitudeTextController.text);
                                    safeSetState(() {});
                                  },
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      '6g9e1lq1' /* e.g. -15.4167 */,
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).grey2,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).red1,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).red1,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    filled: true,
                                    fillColor:
                                        FlutterFlowTheme.of(context).lightGrey3,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    prefixIcon: Icon(
                                      Icons.map,
                                      color:
                                          FlutterFlowTheme.of(context).accent1,
                                      size: 19.0,
                                    ),
                                  ),
                                  style: TextStyle(
                                    fontFamily: 'Helvetica Display Now',
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    fontWeight: FontWeight.normal,
                                    fontSize: 16.5,
                                  ),
                                  maxLines: null,
                                  keyboardType:
                                      (FFKeyboardType.number).flutterValue,
                                  validator: _model
                                      .latitudeTextControllerValidator
                                      .asValidator(context),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Material(
                              color: Colors.transparent,
                              elevation: 1.5,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                child: TextFormField(
                                  controller: _model.longitudeTextController,
                                  focusNode: _model.longitudeFocusNode,
                                  onChanged: (_) => EasyDebounce.debounce(
                                    '_model.longitudeTextController',
                                    Duration(milliseconds: 500),
                                    () async {
                                      _model.longitude = double.tryParse(
                                          _model.longitudeTextController.text);
                                      safeSetState(() {});
                                    },
                                  ),
                                  onFieldSubmitted: (_) async {
                                    _model.longitude = double.tryParse(
                                        _model.longitudeTextController.text);
                                    safeSetState(() {});
                                  },
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      'wrib0yac' /* e.g. 28.2833 */,
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).grey2,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).red1,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).red1,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    filled: true,
                                    fillColor:
                                        FlutterFlowTheme.of(context).lightGrey3,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    prefixIcon: Icon(
                                      Icons.map,
                                      color:
                                          FlutterFlowTheme.of(context).accent1,
                                      size: 19.0,
                                    ),
                                  ),
                                  style: TextStyle(
                                    fontFamily: 'Helvetica Display Now',
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    fontWeight: FontWeight.normal,
                                    fontSize: 16.5,
                                  ),
                                  maxLines: null,
                                  keyboardType:
                                      (FFKeyboardType.number).flutterValue,
                                  validator: _model
                                      .longitudeTextControllerValidator
                                      .asValidator(context),
                                ),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 8.0)),
                      ).animateOnPageLoad(
                          animationsMap['rowOnPageLoadAnimation1']!),
                    ),
                  ),
                if (_model.search)
                  Align(
                    alignment: AlignmentDirectional(0.0, -1.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(12.0, 70.0, 12.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Material(
                              color: Colors.transparent,
                              elevation: 1.5,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Expanded(
                                      child: TextFormField(
                                        controller:
                                            _model.searchQueryTextController,
                                        focusNode: _model.searchQueryFocusNode,
                                        onChanged: (_) => EasyDebounce.debounce(
                                          '_model.searchQueryTextController',
                                          Duration(milliseconds: 500),
                                          () async {
                                            _model.getCoordinatesSearch =
                                                await GetCoordinatesSearchCall
                                                    .call(
                                              q: _model
                                                  .searchQueryTextController
                                                  .text,
                                            );

                                            if ((_model.getCoordinatesSearch
                                                    ?.succeeded ??
                                                true)) {
                                              _model.latitude =
                                                  functions.jsonStringToDouble(
                                                      GetCoordinatesSearchCall
                                                          .latitude(
                                                (_model.getCoordinatesSearch
                                                        ?.jsonBody ??
                                                    ''),
                                              )!);
                                              _model.longitude =
                                                  functions.jsonStringToDouble(
                                                      GetCoordinatesSearchCall
                                                          .longitude(
                                                (_model.getCoordinatesSearch
                                                        ?.jsonBody ??
                                                    ''),
                                              )!);
                                              safeSetState(() {});
                                              safeSetState(() {
                                                _model.latitudeTextController
                                                        ?.text =
                                                    _model.latitude!.toString();
                                              });
                                              safeSetState(() {
                                                _model.longitudeTextController
                                                        ?.text =
                                                    _model.longitude!
                                                        .toString();
                                              });
                                            }

                                            safeSetState(() {});
                                          },
                                        ),
                                        onFieldSubmitted: (_) async {
                                          _model.getCoordinatesSearchSubmit =
                                              await GetCoordinatesSearchCall
                                                  .call(
                                            q: _model
                                                .searchQueryTextController.text,
                                          );

                                          if ((_model.getCoordinatesSearchSubmit
                                                  ?.succeeded ??
                                              true)) {
                                            _model.latitude =
                                                functions.jsonStringToDouble(
                                                    GetCoordinatesSearchCall
                                                        .latitude(
                                              (_model.getCoordinatesSearchSubmit
                                                      ?.jsonBody ??
                                                  ''),
                                            )!);
                                            _model.longitude =
                                                functions.jsonStringToDouble(
                                                    GetCoordinatesSearchCall
                                                        .longitude(
                                              (_model.getCoordinatesSearchSubmit
                                                      ?.jsonBody ??
                                                  ''),
                                            )!);
                                            safeSetState(() {});
                                            safeSetState(() {
                                              _model.latitudeTextController
                                                      ?.text =
                                                  _model.latitude!.toString();
                                            });
                                            safeSetState(() {
                                              _model.longitudeTextController
                                                      ?.text =
                                                  _model.longitude!.toString();
                                            });
                                          }

                                          safeSetState(() {});
                                        },
                                        textCapitalization:
                                            TextCapitalization.words,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          hintText: FFLocalizations.of(context)
                                              .getText(
                                            '6nr1k4qp' /* e.g. Shibuyunji District */,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grey2,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .red1,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .red1,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .lightGrey3,
                                          hoverColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryBackground,
                                          prefixIcon: Icon(
                                            Icons.search,
                                            color: FlutterFlowTheme.of(context)
                                                .accent1,
                                            size: 20.0,
                                          ),
                                        ),
                                        style: TextStyle(
                                          fontFamily: 'Helvetica Display Now',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          fontWeight: FontWeight.normal,
                                          fontSize: 16.5,
                                        ),
                                        maxLines: null,
                                        keyboardType:
                                            (FFKeyboardType.text).flutterValue,
                                        validator: _model
                                            .searchQueryTextControllerValidator
                                            .asValidator(context),
                                        inputFormatters: [
                                          if (!isAndroid && !isiOS)
                                            TextInputFormatter.withFunction(
                                                (oldValue, newValue) {
                                              return TextEditingValue(
                                                selection: newValue.selection,
                                                text: newValue.text
                                                    .toCapitalization(
                                                        TextCapitalization
                                                            .words),
                                              );
                                            }),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 8.0)),
                      ).animateOnPageLoad(
                          animationsMap['rowOnPageLoadAnimation2']!),
                    ),
                  ),
                if (loggedIn)
                  Align(
                    alignment: AlignmentDirectional(1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 140.0, 0.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment:
                            (FFMainAxisAlignment.end).flutterValue,
                        crossAxisAlignment:
                            (FFCrossAxisAlignment.end).flutterValue,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Align(
                            alignment: AlignmentDirectional(1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 12.0, 0.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    (FFMainAxisAlignment.center).flutterValue,
                                children: [
                                  Material(
                                    color: Colors.transparent,
                                    elevation: 2.0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(100.0),
                                    ),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: _model.zoom == 24
                                            ? Color(0x8AFFFFFF)
                                            : FlutterFlowTheme.of(context)
                                                .primaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(100.0),
                                      ),
                                      child: Align(
                                        alignment:
                                            AlignmentDirectional(0.0, 1.0),
                                        child: FlutterFlowIconButton(
                                          borderRadius: 100.0,
                                          buttonSize: 45.0,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryBackground,
                                          icon: Icon(
                                            FFIcons.kplus,
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            size: 22.0,
                                          ),
                                          onPressed: () async {
                                            _model.zoom = _model.zoom + 1;
                                            safeSetState(() {});
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                  Material(
                                    color: Colors.transparent,
                                    elevation: 2.0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(100.0),
                                    ),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: _model.zoom == 24
                                            ? Color(0x8AFFFFFF)
                                            : FlutterFlowTheme.of(context)
                                                .primaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(100.0),
                                      ),
                                      child: Align(
                                        alignment:
                                            AlignmentDirectional(0.0, 1.0),
                                        child: FlutterFlowIconButton(
                                          borderRadius: 100.0,
                                          buttonSize: 45.0,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryBackground,
                                          icon: Icon(
                                            FFIcons.kminus,
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            size: 22.0,
                                          ),
                                          onPressed: () async {
                                            _model.zoom = _model.zoom + -1;
                                            safeSetState(() {});
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 16.0)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
