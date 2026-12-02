import '/auth/custom_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'nav_bar_model.dart';
export 'nav_bar_model.dart';

class NavBarWidget extends StatefulWidget {
  const NavBarWidget({
    super.key,
    required this.currentPage,
    this.sync,
  });

  final String? currentPage;
  final Future Function()? sync;

  @override
  State<NavBarWidget> createState() => _NavBarWidgetState();
}

class _NavBarWidgetState extends State<NavBarWidget>
    with TickerProviderStateMixin {
  late NavBarModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NavBarModel());

    animationsMap.addAll({
      'iconButtonOnActionTriggerAnimation': AnimationInfo(
        trigger: AnimationTrigger.onActionTrigger,
        applyInitialState: true,
        effectsBuilder: () => [
          RotateEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 2400.0.ms,
            begin: 0.0,
            end: 4.5,
          ),
        ],
      ),
    });
    setupAnimations(
      animationsMap.values.where((anim) =>
          anim.trigger == AnimationTrigger.onActionTrigger ||
          !anim.applyInitialState),
      this,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      width: double.infinity,
      height: 90.0,
      decoration: BoxDecoration(
        color: Color(0x00EEEEEE),
      ),
      child: Stack(
        children: [
          Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Material(
                color: Colors.transparent,
                elevation: 2.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100.0),
                ),
                child: Container(
                  width: double.infinity,
                  height: 65.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primaryBackground,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 10.0,
                        color: Color(0x1A57636C),
                        offset: Offset(
                          0.0,
                          -10.0,
                        ),
                        spreadRadius: 0.1,
                      )
                    ],
                    borderRadius: BorderRadius.circular(100.0),
                  ),
                ),
              ),
            ],
          ),
          Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  FlutterFlowIconButton(
                    borderColor: Colors.transparent,
                    borderRadius: 30.0,
                    borderWidth: 1.0,
                    buttonSize: 50.0,
                    icon: Icon(
                      Icons.home_filled,
                      color: widget.currentPage == 'Home'
                          ? FlutterFlowTheme.of(context).primary
                          : FlutterFlowTheme.of(context).accent1,
                      size: 24.0,
                    ),
                    onPressed: () async {
                      context.pushNamed(
                        HomeWidget.routeName,
                        extra: <String, dynamic>{
                          '__transition_info__': TransitionInfo(
                            hasTransition: true,
                            transitionType: PageTransitionType.fade,
                            duration: Duration(milliseconds: 0),
                          ),
                        },
                      );
                    },
                  ),
                  FlutterFlowIconButton(
                    borderColor: Colors.transparent,
                    borderRadius: 30.0,
                    borderWidth: 1.0,
                    buttonSize: 50.0,
                    icon: Icon(
                      Icons.storage,
                      color: widget.currentPage == 'Sync Centre'
                          ? FlutterFlowTheme.of(context).primary
                          : FlutterFlowTheme.of(context).accent1,
                      size: 23.5,
                    ),
                    onPressed: () async {
                      context.pushNamed(
                        SyncCentreWidget.routeName,
                        extra: <String, dynamic>{
                          '__transition_info__': TransitionInfo(
                            hasTransition: true,
                            transitionType: PageTransitionType.fade,
                            duration: Duration(milliseconds: 0),
                          ),
                        },
                      );
                    },
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 4.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Stack(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          children: [
                            Container(
                              width: 63.0,
                              height: 63.0,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    FlutterFlowTheme.of(context).primary,
                                    FlutterFlowTheme.of(context).secondary
                                  ],
                                  stops: [0.0, 1.0],
                                  begin: AlignmentDirectional(1.0, 0.87),
                                  end: AlignmentDirectional(-1.0, -0.87),
                                ),
                                shape: BoxShape.circle,
                              ),
                            ),
                            Container(
                              width: 60.0,
                              height: 60.0,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    FlutterFlowTheme.of(context).primary,
                                    FlutterFlowTheme.of(context).secondary
                                  ],
                                  stops: [0.0, 1.0],
                                  begin: AlignmentDirectional(0.0, -1.0),
                                  end: AlignmentDirectional(0, 1.0),
                                ),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: FlutterFlowTheme.of(context).info,
                                ),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: FlutterFlowIconButton(
                                    borderColor: Colors.transparent,
                                    borderRadius: 80.0,
                                    buttonSize: 60.0,
                                    hoverColor:
                                        FlutterFlowTheme.of(context).secondary,
                                    hoverIconColor:
                                        FlutterFlowTheme.of(context).white,
                                    icon: Icon(
                                      FFIcons.karrowsExchange,
                                      color: FlutterFlowTheme.of(context).white,
                                      size: 22.0,
                                    ),
                                    onPressed: () async {
                                      if (animationsMap[
                                              'iconButtonOnActionTriggerAnimation'] !=
                                          null) {
                                        await animationsMap[
                                                'iconButtonOnActionTriggerAnimation']!
                                            .controller
                                            .forward(from: 0.0);
                                      }
                                      if (FFAppState().isConnected) {
                                        if (FFAppState().pendingPush.length >
                                            0) {
                                          _model.generateBatchID =
                                              await actions.generateBatchID();
                                          _model.generateDeviceID =
                                              await actions
                                                  .getOrCreateDeviceID();
                                          _model.apiAddFarmers =
                                              await FarmersGroup
                                                  .addFarmersBULKCall
                                                  .call(
                                            batchID: _model.generateBatchID,
                                            deviceID: _model.generateDeviceID,
                                            farmersJSONListJson:
                                                FFAppState().pendingPush,
                                            csrfToken: FFAppState().csrfToken,
                                            jwt: currentAuthenticationToken,
                                          );

                                          if ((_model
                                                  .apiAddFarmers?.succeeded ??
                                              true)) {
                                            if (FarmersGroup.addFarmersBULKCall
                                                    .failed(
                                                  (_model.apiAddFarmers
                                                          ?.jsonBody ??
                                                      ''),
                                                )! >
                                                0) {
                                              FFAppState().pendingPush =
                                                  FarmersGroup
                                                      .addFarmersBULKCall
                                                      .failedResults(
                                                        (_model.apiAddFarmers
                                                                ?.jsonBody ??
                                                            ''),
                                                      )!
                                                      .toList()
                                                      .cast<dynamic>();
                                              FFAppState().unsyncedJSON =
                                                  FarmersGroup
                                                      .addFarmersBULKCall
                                                      .failedResults(
                                                        (_model.apiAddFarmers
                                                                ?.jsonBody ??
                                                            ''),
                                                      )!
                                                      .toList()
                                                      .cast<dynamic>();
                                              safeSetState(() {});
                                            } else {
                                              FFAppState().deletePendingPush(
                                                  resetState: true);
                                              FFAppState().deleteUnsyncedJSON(
                                                  resetState: true);
                                              safeSetState(() {});
                                            }

                                            _model.getFarmers =
                                                await FarmersGroup
                                                    .getFarmersCall
                                                    .call(
                                              csrfToken: FFAppState().csrfToken,
                                              jwt: currentAuthenticationToken,
                                            );

                                            FFAppState().synced = FarmersGroup
                                                .addFarmersBULKCall
                                                .created(
                                              (_model.apiAddFarmers?.jsonBody ??
                                                  ''),
                                            )!;
                                            FFAppState().lastSyncTime =
                                                getCurrentTimestamp;
                                            FFAppState().unsynced = FFAppState()
                                                .unsyncedJSON
                                                .length;
                                            FFAppState().farmers =
                                                FarmersGroup.getFarmersCall
                                                    .resultsData(
                                                      (_model.getFarmers
                                                              ?.jsonBody ??
                                                          ''),
                                                    )!
                                                    .toList()
                                                    .cast<dynamic>();
                                            safeSetState(() {});
                                            ScaffoldMessenger.of(context)
                                                .clearSnackBars();
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'Success. ${'${FFAppState().synced.toString()} synced.'} ${'${FFAppState().pendingPush.length.toString()} pending.'} ${'${FFAppState().unsynced.toString()} failed.'}',
                                                  style: TextStyle(
                                                    fontFamily:
                                                        'Helvetica Display Now',
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .white,
                                                    fontSize: 14.0,
                                                  ),
                                                ),
                                                duration: Duration(
                                                    milliseconds: 3000),
                                                backgroundColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                              ),
                                            );
                                            _model.getWeatherSync =
                                                await ForecastCall.call(
                                              query: FFAppState().myProvince,
                                            );

                                            if ((_model.getWeatherSync
                                                    ?.succeeded ??
                                                true)) {
                                              FFAppState().precipitation =
                                                  ForecastCall.precipitation(
                                                (_model.getWeatherSync
                                                        ?.jsonBody ??
                                                    ''),
                                              )!
                                                      .toString();
                                              FFAppState().wind =
                                                  ForecastCall.wind(
                                                (_model.getWeatherSync
                                                        ?.jsonBody ??
                                                    ''),
                                              )!
                                                      .toString();
                                              FFAppState().condition =
                                                  ForecastCall.condition(
                                                (_model.getWeatherSync
                                                        ?.jsonBody ??
                                                    ''),
                                              )!;
                                              FFAppState().temperature =
                                                  ForecastCall.temperature(
                                                (_model.getWeatherSync
                                                        ?.jsonBody ??
                                                    ''),
                                              )!
                                                      .toString();
                                              FFAppState().humidity =
                                                  ForecastCall.humidity(
                                                (_model.getWeatherSync
                                                        ?.jsonBody ??
                                                    ''),
                                              )!
                                                      .toString();
                                              safeSetState(() {});
                                            }
                                          } else {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'Failed. Please try again later.',
                                                  style: TextStyle(
                                                    fontFamily:
                                                        'Helvetica Display Now',
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .white,
                                                    fontSize: 14.0,
                                                  ),
                                                ),
                                                duration: Duration(
                                                    milliseconds: 3000),
                                                backgroundColor:
                                                    FlutterFlowTheme.of(context)
                                                        .red1,
                                              ),
                                            );
                                          }
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'No data pending sync.',
                                                style: TextStyle(
                                                  fontFamily:
                                                      'Helvetica Display Now',
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .white,
                                                  fontSize: 14.0,
                                                ),
                                              ),
                                              duration:
                                                  Duration(milliseconds: 2000),
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                            ),
                                          );
                                        }
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Please wait to have an active internet connection.',
                                              style: TextStyle(
                                                fontFamily:
                                                    'Helvetica Display Now',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                fontSize: 14.0,
                                              ),
                                            ),
                                            duration:
                                                Duration(milliseconds: 2000),
                                            backgroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .grey,
                                          ),
                                        );
                                      }

                                      safeSetState(() {});
                                    },
                                  ).animateOnActionTrigger(
                                    animationsMap[
                                        'iconButtonOnActionTriggerAnimation']!,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  FlutterFlowIconButton(
                    borderColor: Colors.transparent,
                    borderRadius: 30.0,
                    borderWidth: 1.0,
                    buttonSize: 50.0,
                    icon: FaIcon(
                      FaIconData(const IconData(/* solidCompass */ 0xf14e,
                          fontFamily: 'FontAwesomeSolid',
                          fontPackage: 'font_awesome_flutter')),
                      color: widget.currentPage == 'Maps'
                          ? FlutterFlowTheme.of(context).primary
                          : FlutterFlowTheme.of(context).accent1,
                      size: 21.5,
                    ),
                    onPressed: () async {
                      context.pushNamed(
                        MapsWidget.routeName,
                        extra: <String, dynamic>{
                          '__transition_info__': TransitionInfo(
                            hasTransition: true,
                            transitionType: PageTransitionType.fade,
                            duration: Duration(milliseconds: 0),
                          ),
                        },
                      );
                    },
                  ),
                  FlutterFlowIconButton(
                    borderColor: Colors.transparent,
                    borderRadius: 30.0,
                    borderWidth: 1.0,
                    buttonSize: 50.0,
                    icon: Icon(
                      Icons.settings,
                      color: widget.currentPage == 'Settings'
                          ? FlutterFlowTheme.of(context).primary
                          : FlutterFlowTheme.of(context).accent1,
                      size: 24.0,
                    ),
                    onPressed: () async {
                      context.pushNamed(
                        SettingsWidget.routeName,
                        extra: <String, dynamic>{
                          '__transition_info__': TransitionInfo(
                            hasTransition: true,
                            transitionType: PageTransitionType.fade,
                            duration: Duration(milliseconds: 0),
                          ),
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
