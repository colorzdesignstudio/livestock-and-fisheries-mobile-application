import '/auth/custom_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/components/main_menu_widget.dart';
import '/components/nav_bar_widget.dart';
import '/components/recent_geo_reports_widget.dart';
import '/components/stats_dashboard2_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'home_model.dart';
export 'home_model.dart';

class HomeWidget extends StatefulWidget {
  const HomeWidget({super.key});

  static String routeName = 'Home';
  static String routePath = '/home';

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> with TickerProviderStateMixin {
  late HomeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      FFAppState().currentPage = 'Home';
      safeSetState(() {});
      if (FFAppState().isConnected) {
        await Future.wait([
          Future(() async {
            if (FFAppState().myProvince != '') {
              _model.apiDistricts =
                  await GeoDataGroup.getDistrictsWithinAProvinceCall.call(
                provinceID: () {
                  if (FFAppState().myProvince == 'Central') {
                    return 1;
                  } else if (FFAppState().myProvince == 'Copperbelt') {
                    return 2;
                  } else if (FFAppState().myProvince == 'Eastern') {
                    return 3;
                  } else if (FFAppState().myProvince == 'Luapula') {
                    return 4;
                  } else if (FFAppState().myProvince == 'Lusaka') {
                    return 5;
                  } else if (FFAppState().myProvince == 'Muchinga') {
                    return 6;
                  } else if (FFAppState().myProvince == 'Northern') {
                    return 7;
                  } else if (FFAppState().myProvince == 'Northwestern') {
                    return 8;
                  } else if (FFAppState().myProvince == 'Southern') {
                    return 9;
                  } else {
                    return 10;
                  }
                }(),
                jwt: currentAuthenticationToken,
                csrfToken: FFAppState().csrfToken,
              );

              if ((_model.apiDistricts?.succeeded ?? true)) {
                FFAppState().districts =
                    GeoDataGroup.getDistrictsWithinAProvinceCall
                        .name(
                          (_model.apiDistricts?.jsonBody ?? ''),
                        )!
                        .toList()
                        .cast<String>();
                FFAppState().districtsIDs = functions
                    .convertStringListToIntList(
                        GeoDataGroup.getDistrictsWithinAProvinceCall
                            .id(
                              (_model.apiDistricts?.jsonBody ?? ''),
                            )!
                            .toList())
                    .toList()
                    .cast<int>();
                safeSetState(() {});
              }
            }
          }),
          Future(() async {
            if ((FFAppState().pendingPush.isNotEmpty) &&
                FFAppState().autoSync) {
              _model.generateBatchIDLoad = await actions.generateBatchID();
              _model.generateDeviceIDLoad = await actions.getOrCreateDeviceID();
              _model.apiAddFarmersLoad =
                  await FarmersGroup.addFarmersBULKCall.call(
                batchID: _model.generateBatchIDLoad,
                deviceID: _model.generateDeviceIDLoad,
                farmersJSONListJson: FFAppState().pendingPush,
                csrfToken: FFAppState().csrfToken,
                jwt: currentAuthenticationToken,
              );

              if ((_model.apiAddFarmersLoad?.succeeded ?? true)) {
                if (FarmersGroup.addFarmersBULKCall.failed(
                      (_model.apiAddFarmersLoad?.jsonBody ?? ''),
                    )! >
                    0) {
                  FFAppState().pendingPush = FarmersGroup.addFarmersBULKCall
                      .failedResults(
                        (_model.apiAddFarmersLoad?.jsonBody ?? ''),
                      )!
                      .toList()
                      .cast<dynamic>();
                  FFAppState().unsyncedJSON = FarmersGroup.addFarmersBULKCall
                      .failedResults(
                        (_model.apiAddFarmersLoad?.jsonBody ?? ''),
                      )!
                      .toList()
                      .cast<dynamic>();
                  safeSetState(() {});
                } else {
                  FFAppState().deletePendingPush(resetState: true);
                  FFAppState().deleteUnsyncedJSON(resetState: true);
                  safeSetState(() {});
                }

                _model.getFarmersLoad = await FarmersGroup.getFarmersCall.call(
                  csrfToken: FFAppState().csrfToken,
                  jwt: currentAuthenticationToken,
                );

                FFAppState().synced = FarmersGroup.addFarmersBULKCall.created(
                  (_model.apiAddFarmersLoad?.jsonBody ?? ''),
                )!;
                FFAppState().lastSyncTime = getCurrentTimestamp;
                FFAppState().unsynced = FFAppState().unsyncedJSON.length;
                FFAppState().farmers = FarmersGroup.getFarmersCall
                    .resultsData(
                      (_model.getFarmersLoad?.jsonBody ?? ''),
                    )!
                    .toList()
                    .cast<dynamic>();
                safeSetState(() {});
                ScaffoldMessenger.of(context).clearSnackBars();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Success. ${'${FFAppState().synced.toString()} synced.'} ${'${FFAppState().pendingPush.length.toString()} pending.'} ${'${FFAppState().unsynced.toString()} failed.'}',
                      style: TextStyle(
                        fontFamily: 'Helvetica Display Now',
                        color: FlutterFlowTheme.of(context).white,
                        fontSize: 14.0,
                      ),
                    ),
                    duration: Duration(milliseconds: 3000),
                    backgroundColor: FlutterFlowTheme.of(context).primary,
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Failed to sync. Please check your internet connection.',
                      style: TextStyle(
                        fontFamily: 'Helvetica Display Now',
                        color: FlutterFlowTheme.of(context).white,
                        fontSize: 14.0,
                      ),
                    ),
                    duration: Duration(milliseconds: 3000),
                    backgroundColor: FlutterFlowTheme.of(context).red1,
                  ),
                );
              }
            }
          }),
        ]);
      }
    });

    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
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
    // On page dispose action.
    () async {
      while (FFAppState().isConnected &&
          (FFAppState().pendingPush.length > 0) &&
          FFAppState().autoSync) {
        _model.generateBatchID = await actions.generateBatchID();
        _model.generateDeviceID = await actions.getOrCreateDeviceID();
        _model.apiAddFarmers = await FarmersGroup.addFarmersBULKCall.call(
          batchID: _model.generateBatchID,
          deviceID: _model.generateDeviceID,
          farmersJSONListJson: FFAppState().pendingPush,
          csrfToken: FFAppState().csrfToken,
          jwt: currentAuthenticationToken,
        );

        if ((_model.apiAddFarmers?.succeeded ?? true)) {
          if (FarmersGroup.addFarmersBULKCall.failed(
                (_model.apiAddFarmers?.jsonBody ?? ''),
              )! >
              0) {
            FFAppState().pendingPush = FarmersGroup.addFarmersBULKCall
                .failedResults(
                  (_model.apiAddFarmers?.jsonBody ?? ''),
                )!
                .toList()
                .cast<dynamic>();
            FFAppState().unsyncedJSON = FarmersGroup.addFarmersBULKCall
                .failedResults(
                  (_model.apiAddFarmers?.jsonBody ?? ''),
                )!
                .toList()
                .cast<dynamic>();
            safeSetState(() {});
          } else {
            FFAppState().deletePendingPush(resetState: true);
            FFAppState().deleteUnsyncedJSON(resetState: true);
            safeSetState(() {});
          }

          _model.getFarmers = await FarmersGroup.getFarmersCall.call(
            csrfToken: FFAppState().csrfToken,
            jwt: currentAuthenticationToken,
          );

          FFAppState().synced = FarmersGroup.addFarmersBULKCall.created(
            (_model.apiAddFarmers?.jsonBody ?? ''),
          )!;
          FFAppState().lastSyncTime = getCurrentTimestamp;
          FFAppState().unsynced = FFAppState().unsyncedJSON.length;
          FFAppState().farmers = FarmersGroup.getFarmersCall
              .resultsData(
                (_model.getFarmers?.jsonBody ?? ''),
              )!
              .toList()
              .cast<dynamic>();
          safeSetState(() {});
          ScaffoldMessenger.of(context).clearSnackBars();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Success. ${'${FFAppState().synced.toString()} synced.'} ${'${FFAppState().pendingPush.length.toString()} pending.'} ${'${FFAppState().unsynced.toString()} failed.'}',
                style: TextStyle(
                  fontFamily: 'Helvetica Display Now',
                  color: FlutterFlowTheme.of(context).white,
                  fontSize: 14.0,
                ),
              ),
              duration: Duration(milliseconds: 3000),
              backgroundColor: FlutterFlowTheme.of(context).primary,
            ),
          );
          await Future.delayed(
            Duration(
              milliseconds: 10000,
            ),
          );
        } else {
          await Future.delayed(
            Duration(
              milliseconds: 10000,
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Failed. Please try again later.',
                style: TextStyle(
                  fontFamily: 'Helvetica Display Now',
                  color: FlutterFlowTheme.of(context).white,
                  fontSize: 14.0,
                ),
              ),
              duration: Duration(milliseconds: 3000),
              backgroundColor: FlutterFlowTheme.of(context).red1,
            ),
          );
        }
      }
    }();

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
        body: SafeArea(
          top: true,
          child: Stack(
            children: [
              if (responsiveVisibility(
                context: context,
                tabletLandscape: false,
                desktop: false,
              ))
                SingleChildScrollView(
                  controller: _model.columnScrollController,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Stack(
                        children: [
                          Material(
                            color: Colors.transparent,
                            elevation: 3.0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(24.0),
                                bottomRight: Radius.circular(24.0),
                              ),
                            ),
                            child: Container(
                              width: MediaQuery.sizeOf(context).width,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: Image.asset(
                                    'assets/images/Sunnt_Farmland.png',
                                  ).image,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 4.0,
                                    color: Color(0x33000000),
                                    offset: Offset(
                                      0.0,
                                      2.0,
                                    ),
                                    spreadRadius: 0.0,
                                  )
                                ],
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(24.0),
                                  bottomRight: Radius.circular(24.0),
                                ),
                                shape: BoxShape.rectangle,
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFF0E1011),
                                      Color(0x72136643)
                                    ],
                                    stops: [0.0, 1.0],
                                    begin: AlignmentDirectional(0.0, -1.0),
                                    end: AlignmentDirectional(0, 1.0),
                                  ),
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(24.0),
                                    bottomRight: Radius.circular(24.0),
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(24.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 8.0, 0.0, 8.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                        '4r4m68iq' /* Welcome, */,
                                                      ),
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .labelMedium
                                                          .override(
                                                            fontFamily:
                                                                'Helvetica Display Now',
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .grey2,
                                                            fontSize: 14.0,
                                                            letterSpacing: 0.4,
                                                            lineHeight: 1.38,
                                                          ),
                                                    ),
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Text(
                                                          valueOrDefault<
                                                              String>(
                                                            currentUserData
                                                                ?.fullName,
                                                            'Mweemba Simuyi',
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .titleLarge
                                                              .override(
                                                                fontFamily:
                                                                    'Helvetica Display Now',
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .info,
                                                                fontSize: 16.0,
                                                                letterSpacing:
                                                                    0.4,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                lineHeight:
                                                                    1.27,
                                                              ),
                                                        ),
                                                      ].divide(
                                                          SizedBox(width: 4.0)),
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 2.0)),
                                                ),
                                              ].divide(SizedBox(width: 10.0)),
                                            ),
                                            Container(
                                              height: 30.0,
                                              decoration: BoxDecoration(
                                                color: FFAppState().isConnected
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .online
                                                    : FlutterFlowTheme.of(
                                                            context)
                                                        .red2,
                                                borderRadius:
                                                    BorderRadius.circular(80.0),
                                                border: Border.all(
                                                  color:
                                                      FFAppState().isConnected
                                                          ? FlutterFlowTheme.of(
                                                                  context)
                                                              .primary
                                                          : FlutterFlowTheme.of(
                                                                  context)
                                                              .red1,
                                                ),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        10.0, 0.0, 10.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      (FFMainAxisAlignment
                                                              .center)
                                                          .flutterValue,
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          FFAppState()
                                                                  .isConnected
                                                              ? 'Online'
                                                              : 'Offline',
                                                          'Offline',
                                                        ),
                                                        maxLines: 1,
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .titleSmall
                                                            .override(
                                                              fontFamily:
                                                                  'Helvetica Display Now',
                                                              color: FFAppState().isConnected
                                                                  ? FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondary
                                                                  : FlutterFlowTheme.of(
                                                                          context)
                                                                      .red1,
                                                              fontSize: 13.0,
                                                              letterSpacing:
                                                                  0.6,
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
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Color(0x21FFFFFF),
                                          borderRadius:
                                              BorderRadius.circular(16.0),
                                          border: Border.all(
                                            color: Color(0xB9DBE2E7),
                                            width: 0.7,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(16.0),
                                          child: Container(
                                            decoration: BoxDecoration(),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Expanded(
                                                  flex: 4,
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Expanded(
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              (FFMainAxisAlignment
                                                                      .spaceBetween)
                                                                  .flutterValue,
                                                          crossAxisAlignment:
                                                              (FFCrossAxisAlignment
                                                                      .end)
                                                                  .flutterValue,
                                                          textBaseline:
                                                              TextBaseline
                                                                  .alphabetic,
                                                          children: [
                                                            Expanded(
                                                              flex: 7,
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    mainAxisAlignment:
                                                                        (FFMainAxisAlignment.spaceBetween)
                                                                            .flutterValue,
                                                                    children: [
                                                                      Expanded(
                                                                        child:
                                                                            Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children:
                                                                              [
                                                                            Icon(
                                                                              Icons.location_on,
                                                                              color: FlutterFlowTheme.of(context).white,
                                                                              size: 15.0,
                                                                            ),
                                                                            Expanded(
                                                                              child: Text(
                                                                                '${valueOrDefault<String>(
                                                                                  FFAppState().myProvince,
                                                                                  'Lusaka',
                                                                                )}, Zambia',
                                                                                maxLines: 1,
                                                                                style: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                      fontFamily: 'Helvetica Display Now',
                                                                                      fontSize: 13.0,
                                                                                      letterSpacing: 0.4,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ].divide(SizedBox(width: 5.0)),
                                                                        ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            5.0)),
                                                                  ),
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        (FFCrossAxisAlignment.start)
                                                                            .flutterValue,
                                                                    textBaseline:
                                                                        TextBaseline
                                                                            .alphabetic,
                                                                    children: [
                                                                      Text(
                                                                        valueOrDefault<
                                                                            String>(
                                                                          FFAppState()
                                                                              .temperature,
                                                                          '0',
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .displayLarge
                                                                            .override(
                                                                              fontFamily: 'Helvetica Display Now',
                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                              fontSize: 30.0,
                                                                              letterSpacing: 0.4,
                                                                              fontWeight: FontWeight.w500,
                                                                            ),
                                                                      ),
                                                                      Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          '457yvskp' /* °c */,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .displayLarge
                                                                            .override(
                                                                              fontFamily: 'Helvetica Display Now',
                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                              fontSize: 17.0,
                                                                              letterSpacing: 0.2,
                                                                              fontWeight: FontWeight.w500,
                                                                            ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            2.0)),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        10.0)),
                                                              ),
                                                            ),
                                                            Expanded(
                                                              flex: 5,
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    mainAxisAlignment:
                                                                        (FFMainAxisAlignment.end)
                                                                            .flutterValue,
                                                                    children: [
                                                                      Icon(
                                                                        Icons
                                                                            .cloudy_snowing,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .white,
                                                                        size:
                                                                            24.0,
                                                                      ),
                                                                    ]
                                                                        .divide(SizedBox(
                                                                            width:
                                                                                6.0))
                                                                        .addToEnd(SizedBox(
                                                                            width:
                                                                                8.0)),
                                                                  ),
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        (FFCrossAxisAlignment.start)
                                                                            .flutterValue,
                                                                    textBaseline:
                                                                        TextBaseline
                                                                            .alphabetic,
                                                                    children: [
                                                                      Expanded(
                                                                        child:
                                                                            Column(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children:
                                                                              [
                                                                            Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: (FFMainAxisAlignment.end).flutterValue,
                                                                              children: [
                                                                                Text(
                                                                                  valueOrDefault<String>(
                                                                                    FFAppState().condition,
                                                                                    'Bright and Sunny',
                                                                                  ),
                                                                                  textAlign: TextAlign.end,
                                                                                  maxLines: 1,
                                                                                  style: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                        fontFamily: 'Helvetica Display Now',
                                                                                        color: FlutterFlowTheme.of(context).grey2,
                                                                                        fontSize: 12.0,
                                                                                        letterSpacing: 0.4,
                                                                                      ),
                                                                                ),
                                                                              ].divide(SizedBox(width: 6.0)),
                                                                            ),
                                                                            Row(
                                                                              mainAxisSize: MainAxisSize.max,
                                                                              mainAxisAlignment: (FFMainAxisAlignment.end).flutterValue,
                                                                              crossAxisAlignment: (FFCrossAxisAlignment.start).flutterValue,
                                                                              textBaseline: TextBaseline.alphabetic,
                                                                              children: [
                                                                                Expanded(
                                                                                  child: Text(
                                                                                    valueOrDefault<String>(
                                                                                      functions.formatDateToLongStyle(getCurrentTimestamp.toString()),
                                                                                      '-',
                                                                                    ),
                                                                                    textAlign: TextAlign.end,
                                                                                    maxLines: 1,
                                                                                    style: FlutterFlowTheme.of(context).titleSmall.override(
                                                                                          fontFamily: 'Helvetica Display Now',
                                                                                          fontSize: 12.0,
                                                                                          letterSpacing: 0.4,
                                                                                        ),
                                                                                  ),
                                                                                ),
                                                                              ].divide(SizedBox(width: 2.0)),
                                                                            ),
                                                                          ].divide(SizedBox(height: 6.0)),
                                                                        ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            2.0)),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        10.0)),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Divider(
                                                        thickness: 0.5,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .white,
                                                      ),
                                                      Expanded(
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              (FFMainAxisAlignment
                                                                      .spaceBetween)
                                                                  .flutterValue,
                                                          crossAxisAlignment:
                                                              (FFCrossAxisAlignment
                                                                      .center)
                                                                  .flutterValue,
                                                          textBaseline:
                                                              TextBaseline
                                                                  .alphabetic,
                                                          children: [
                                                            Expanded(
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    mainAxisAlignment:
                                                                        (FFMainAxisAlignment.start)
                                                                            .flutterValue,
                                                                    children: [
                                                                      Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          'a0hpslva' /* Precipitation */,
                                                                        ),
                                                                        maxLines:
                                                                            1,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .override(
                                                                              fontFamily: 'Helvetica Display Now',
                                                                              color: FlutterFlowTheme.of(context).grey2,
                                                                              fontSize: 12.0,
                                                                              letterSpacing: 0.4,
                                                                            ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            6.0)),
                                                                  ),
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        (FFCrossAxisAlignment.start)
                                                                            .flutterValue,
                                                                    textBaseline:
                                                                        TextBaseline
                                                                            .alphabetic,
                                                                    children: [
                                                                      Text(
                                                                        '${valueOrDefault<String>(
                                                                          FFAppState()
                                                                              .precipitation,
                                                                          '3',
                                                                        )} mm',
                                                                        maxLines:
                                                                            1,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .override(
                                                                              fontFamily: 'Helvetica Display Now',
                                                                              fontSize: 12.0,
                                                                              letterSpacing: 0.4,
                                                                            ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            2.0)),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        4.0)),
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              height: 30.0,
                                                              child:
                                                                  VerticalDivider(
                                                                thickness: 0.5,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .white,
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    mainAxisAlignment:
                                                                        (FFMainAxisAlignment.start)
                                                                            .flutterValue,
                                                                    children: [
                                                                      Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          'd9hc8yia' /* Humidity */,
                                                                        ),
                                                                        maxLines:
                                                                            1,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .override(
                                                                              fontFamily: 'Helvetica Display Now',
                                                                              color: FlutterFlowTheme.of(context).grey2,
                                                                              fontSize: 12.0,
                                                                              letterSpacing: 0.4,
                                                                            ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            6.0)),
                                                                  ),
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        (FFCrossAxisAlignment.start)
                                                                            .flutterValue,
                                                                    textBaseline:
                                                                        TextBaseline
                                                                            .alphabetic,
                                                                    children: [
                                                                      Text(
                                                                        '${valueOrDefault<String>(
                                                                          FFAppState()
                                                                              .humidity,
                                                                          '0',
                                                                        )} %',
                                                                        maxLines:
                                                                            1,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .override(
                                                                              fontFamily: 'Helvetica Display Now',
                                                                              fontSize: 12.0,
                                                                              letterSpacing: 0.4,
                                                                            ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            2.0)),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        4.0)),
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              height: 30.0,
                                                              child:
                                                                  VerticalDivider(
                                                                thickness: 0.5,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .white,
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    mainAxisAlignment:
                                                                        (FFMainAxisAlignment.start)
                                                                            .flutterValue,
                                                                    children: [
                                                                      Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          'kl7ml051' /* Wind Speed */,
                                                                        ),
                                                                        maxLines:
                                                                            1,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .override(
                                                                              fontFamily: 'Helvetica Display Now',
                                                                              color: FlutterFlowTheme.of(context).grey2,
                                                                              fontSize: 12.0,
                                                                              letterSpacing: 0.4,
                                                                            ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            6.0)),
                                                                  ),
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    crossAxisAlignment:
                                                                        (FFCrossAxisAlignment.start)
                                                                            .flutterValue,
                                                                    textBaseline:
                                                                        TextBaseline
                                                                            .alphabetic,
                                                                    children: [
                                                                      Text(
                                                                        '${valueOrDefault<String>(
                                                                          FFAppState()
                                                                              .wind,
                                                                          '16',
                                                                        )} km/h',
                                                                        maxLines:
                                                                            1,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .titleSmall
                                                                            .override(
                                                                              fontFamily: 'Helvetica Display Now',
                                                                              fontSize: 12.0,
                                                                              letterSpacing: 0.4,
                                                                            ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            2.0)),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        4.0)),
                                                              ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 12.0)),
                                                        ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 4.0)),
                                                  ),
                                                ),
                                              ].divide(SizedBox(width: 18.0)),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(height: 12.0)),
                                  ),
                                ),
                              ),
                            ),
                          ).animateOnPageLoad(
                              animationsMap['containerOnPageLoadAnimation']!),
                        ],
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Divider(
                                  thickness: 0.5,
                                  color: FlutterFlowTheme.of(context).grey2,
                                ),
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            24.0, 6.0, 24.0, 6.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              (FFMainAxisAlignment.spaceBetween)
                                                  .flutterValue,
                                          children: [
                                            Expanded(
                                              child: RichText(
                                                textScaler:
                                                    MediaQuery.of(context)
                                                        .textScaler,
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                        'aye5qnj1' /* Sync Statistics */,
                                                      ),
                                                      style: TextStyle(),
                                                    )
                                                  ],
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'Helvetica Display Now',
                                                        fontSize: 18.0,
                                                        letterSpacing: 0.4,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                                textAlign: TextAlign.start,
                                              ),
                                            ),
                                            Expanded(
                                              child: Align(
                                                alignment: AlignmentDirectional(
                                                    1.0, 0.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      (FFMainAxisAlignment.end)
                                                          .flutterValue,
                                                  children: [
                                                    Icon(
                                                      FFIcons.kclock,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .accent1,
                                                      size: 14.0,
                                                    ),
                                                    RichText(
                                                      textScaler:
                                                          MediaQuery.of(context)
                                                              .textScaler,
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: FFAppState()
                                                                        .lastSyncTime !=
                                                                    null
                                                                ? functions.formatRelativeDateTime(
                                                                    FFAppState()
                                                                        .lastSyncTime!
                                                                        .toString())
                                                                : '',
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'Helvetica Display Now',
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryText,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontSize: 13.0,
                                                              fontStyle:
                                                                  FontStyle
                                                                      .normal,
                                                            ),
                                                          )
                                                        ],
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              fontFamily:
                                                                  'Helvetica Display Now',
                                                              fontSize: 16.0,
                                                              letterSpacing:
                                                                  0.4,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                      ),
                                                      textAlign:
                                                          TextAlign.start,
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 5.0)),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Divider(
                                        thickness: 0.5,
                                        color:
                                            FlutterFlowTheme.of(context).grey2,
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 4.0, 0.0, 4.0),
                                    child: wrapWithModel(
                                      model: _model.statsDashboard2Model,
                                      updateCallback: () => safeSetState(() {}),
                                      updateOnChange: true,
                                      child: StatsDashboard2Widget(
                                        farmers: valueOrDefault<int>(
                                          FFAppState().farmers.length,
                                          0,
                                        ),
                                        synced: FFAppState().synced,
                                        pending: valueOrDefault<int>(
                                          FFAppState().pendingPush.length,
                                          0,
                                        ),
                                        unsynced: FFAppState().unsynced,
                                      ),
                                    ),
                                  ),
                                ),
                                Divider(
                                  thickness: 0.5,
                                  color: FlutterFlowTheme.of(context).grey2,
                                ),
                              ],
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 6.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 6.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'sp7dej69' /* Quick Actions */,
                                                    ),
                                                    maxLines: 1,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .titleSmall
                                                        .override(
                                                          fontFamily:
                                                              'Helvetica Display Now',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          fontSize: 18.0,
                                                          letterSpacing: 0.4,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                  ),
                                                ].addToStart(
                                                    SizedBox(width: 24.0)),
                                              ),
                                            ),
                                            Divider(
                                              thickness: 0.5,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grey2,
                                            ),
                                            Expanded(
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 4.0, 0.0, 4.0),
                                                child: wrapWithModel(
                                                  model: _model.mainMenuModel,
                                                  updateCallback: () =>
                                                      safeSetState(() {}),
                                                  updateOnChange: true,
                                                  child: MainMenuWidget(),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Divider(
                                      thickness: 0.5,
                                      color: FlutterFlowTheme.of(context).grey2,
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          12.0, 3.0, 12.0, 2.0),
                                      child: wrapWithModel(
                                        model: _model.recentGeoReportsModel,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: RecentGeoReportsWidget(
                                          updates: _model.recentGeoUpdates,
                                        ),
                                      ),
                                    ),
                                  ].divide(SizedBox(height: 6.0)),
                                ),
                              ],
                            ),
                          ].divide(SizedBox(height: 5.0)),
                        ),
                      ),
                    ].addToEnd(SizedBox(height: 95.0)),
                  ),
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
              Align(
                alignment: AlignmentDirectional(0.0, 1.0),
                child: Container(
                  width: 1.0,
                  height: 1.0,
                  child: custom_widgets.ConnectivityListener(
                    width: 1.0,
                    height: 1.0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
