import '/components/nav_bar_widget.dart';
import '/components/no_data_widget.dart';
import '/components/stats_dashboard_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'sync_centre_model.dart';
export 'sync_centre_model.dart';

/// Sync Centre
class SyncCentreWidget extends StatefulWidget {
  const SyncCentreWidget({super.key});

  static String routeName = 'SyncCentre';
  static String routePath = '/records';

  @override
  State<SyncCentreWidget> createState() => _SyncCentreWidgetState();
}

class _SyncCentreWidgetState extends State<SyncCentreWidget>
    with TickerProviderStateMixin {
  late SyncCentreModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SyncCentreModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      FFAppState().currentPage = 'Sync Centre';
      safeSetState(() {});
    });

    _model.tabBarController = TabController(
      vsync: this,
      length: 3,
      initialIndex: 0,
    )..addListener(() => safeSetState(() {}));

    animationsMap.addAll({
      'listViewOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1000.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 300.0.ms,
            duration: 1000.0.ms,
            begin: Offset(0.0, -10.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'columnOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1000.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 300.0.ms,
            duration: 1000.0.ms,
            begin: Offset(-20.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'columnOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 600.0.ms,
            duration: 600.0.ms,
            begin: Offset(-10.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'containerOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1000.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 300.0.ms,
            duration: 1000.0.ms,
            begin: Offset(-20.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'textOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'textOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'listViewOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1000.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 300.0.ms,
            duration: 1000.0.ms,
            begin: Offset(0.0, -10.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'columnOnPageLoadAnimation3': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1000.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 300.0.ms,
            duration: 1000.0.ms,
            begin: Offset(-20.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'columnOnPageLoadAnimation4': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 600.0.ms,
            duration: 600.0.ms,
            begin: Offset(-10.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'containerOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1000.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 300.0.ms,
            duration: 1000.0.ms,
            begin: Offset(-20.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'textOnPageLoadAnimation3': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'textOnPageLoadAnimation4': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'listViewOnPageLoadAnimation3': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1000.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 300.0.ms,
            duration: 1000.0.ms,
            begin: Offset(0.0, -10.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'columnOnPageLoadAnimation5': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1000.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 300.0.ms,
            duration: 1000.0.ms,
            begin: Offset(-20.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'columnOnPageLoadAnimation6': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 600.0.ms,
            duration: 600.0.ms,
            begin: Offset(-10.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'containerOnPageLoadAnimation3': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1000.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 300.0.ms,
            duration: 1000.0.ms,
            begin: Offset(-20.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'textOnPageLoadAnimation5': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'textOnPageLoadAnimation6': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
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
            title: Text(
              FFLocalizations.of(context).getText(
                'fh0e0onf' /* Sync Centre */,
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
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 6.0, 0.0, 0.0),
                                child: wrapWithModel(
                                  model: _model.statsDashboardModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: StatsDashboardWidget(
                                    synced: FFAppState().farmers.length,
                                    pending: FFAppState().pendingPush.length,
                                    unsynced: FFAppState().unsyncedJSON.length,
                                  ),
                                ),
                              ),
                              Divider(
                                height: 12.0,
                                thickness: 1.0,
                                color: FlutterFlowTheme.of(context).grey2,
                              ),
                            ],
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 6.0, 0.0, 0.0),
                              child: Column(
                                children: [
                                  Align(
                                    alignment: Alignment(0.0, 0),
                                    child: TabBar(
                                      labelColor: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      unselectedLabelColor:
                                          FlutterFlowTheme.of(context)
                                              .secondaryText,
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
                                                fontFamily:
                                                    'Helvetica Display Now',
                                                letterSpacing: 0.4,
                                                fontWeight: FontWeight.normal,
                                              ),
                                      indicatorColor: () {
                                        if (_model.currentTab == 'Synced') {
                                          return FlutterFlowTheme.of(context)
                                              .primary;
                                        } else if (_model.currentTab ==
                                            'Unsynced') {
                                          return FlutterFlowTheme.of(context)
                                              .red1;
                                        } else {
                                          return FlutterFlowTheme.of(context)
                                              .tertiary;
                                        }
                                      }(),
                                      indicatorWeight: 2.5,
                                      tabs: [
                                        Tab(
                                          text: FFLocalizations.of(context)
                                              .getText(
                                            'uh190twm' /* Pending */,
                                          ),
                                          iconMargin:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 4.0, 0.0),
                                        ),
                                        Tab(
                                          text: FFLocalizations.of(context)
                                              .getText(
                                            'wygtqtnj' /* Synced */,
                                          ),
                                        ),
                                        Tab(
                                          text: FFLocalizations.of(context)
                                              .getText(
                                            'rtjusjcq' /* Unsynced */,
                                          ),
                                        ),
                                      ],
                                      controller: _model.tabBarController,
                                      onTap: (i) async {
                                        [
                                          () async {
                                            _model.currentTab = 'Pending';
                                            safeSetState(() {});
                                          },
                                          () async {
                                            _model.currentTab = 'Synced';
                                            safeSetState(() {});
                                          },
                                          () async {
                                            _model.currentTab = 'Unsynced';
                                            safeSetState(() {});
                                          }
                                        ][i]();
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
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Expanded(
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    8.0,
                                                                    0.0,
                                                                    6.0),
                                                        child: Builder(
                                                          builder: (context) {
                                                            final topClients =
                                                                FFAppState()
                                                                    .pendingPush
                                                                    .map((e) =>
                                                                        e)
                                                                    .toList();
                                                            if (topClients
                                                                .isEmpty) {
                                                              return NoDataWidget();
                                                            }

                                                            return ListView
                                                                .builder(
                                                              padding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              shrinkWrap: true,
                                                              scrollDirection:
                                                                  Axis.vertical,
                                                              itemCount:
                                                                  topClients
                                                                      .length,
                                                              itemBuilder: (context,
                                                                  topClientsIndex) {
                                                                final topClientsItem =
                                                                    topClients[
                                                                        topClientsIndex];
                                                                return Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          4.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        children: [
                                                                          Expanded(
                                                                            child:
                                                                                Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                                                                              child: Column(
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                children: [
                                                                                  Expanded(
                                                                                    child: Row(
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                                                      children: [
                                                                                        Expanded(
                                                                                          flex: 10,
                                                                                          child: Column(
                                                                                            mainAxisSize: MainAxisSize.max,
                                                                                            mainAxisAlignment: MainAxisAlignment.center,
                                                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                                                            children: [
                                                                                              Expanded(
                                                                                                child: Row(
                                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                                  children: [
                                                                                                    Expanded(
                                                                                                      flex: 3,
                                                                                                      child: Row(
                                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                                        children: [
                                                                                                          Expanded(
                                                                                                            flex: 6,
                                                                                                            child: Container(
                                                                                                              width: double.infinity,
                                                                                                              height: 42.0,
                                                                                                              decoration: BoxDecoration(
                                                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                                              ),
                                                                                                              child: Column(
                                                                                                                mainAxisSize: MainAxisSize.max,
                                                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                                children: [
                                                                                                                  Expanded(
                                                                                                                    child: Row(
                                                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                                                      children: [
                                                                                                                        Align(
                                                                                                                          alignment: AlignmentDirectional(-1.0, 0.0),
                                                                                                                          child: Text(
                                                                                                                            '${valueOrDefault<String>(
                                                                                                                              getJsonField(
                                                                                                                                topClientsItem,
                                                                                                                                r'''$.first_name''',
                                                                                                                              )?.toString(),
                                                                                                                              'Mweemba',
                                                                                                                            )} ${valueOrDefault<String>(
                                                                                                                              getJsonField(
                                                                                                                                topClientsItem,
                                                                                                                                r'''$.surname''',
                                                                                                                              )?.toString(),
                                                                                                                              'Simuyi',
                                                                                                                            )}',
                                                                                                                            textAlign: TextAlign.start,
                                                                                                                            maxLines: 1,
                                                                                                                            style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                                                  fontFamily: 'Helvetica Display Now',
                                                                                                                                  color: FlutterFlowTheme.of(context).primaryText,
                                                                                                                                  fontSize: 17.0,
                                                                                                                                  letterSpacing: 0.4,
                                                                                                                                  fontWeight: FontWeight.bold,
                                                                                                                                ),
                                                                                                                          ).animateOnPageLoad(animationsMap['textOnPageLoadAnimation1']!),
                                                                                                                        ),
                                                                                                                      ].divide(SizedBox(width: 4.0)),
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                  Expanded(
                                                                                                                    child: Row(
                                                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                                                      children: [
                                                                                                                        Expanded(
                                                                                                                          child: Align(
                                                                                                                            alignment: AlignmentDirectional(-1.0, 0.0),
                                                                                                                            child: Text(
                                                                                                                              valueOrDefault<String>(
                                                                                                                                getJsonField(
                                                                                                                                  topClientsItem,
                                                                                                                                  r'''$.nrc''',
                                                                                                                                )?.toString(),
                                                                                                                                '360140/10/1',
                                                                                                                              ),
                                                                                                                              textAlign: TextAlign.start,
                                                                                                                              maxLines: 1,
                                                                                                                              style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                                                    fontFamily: 'Helvetica Display Now',
                                                                                                                                    color: FlutterFlowTheme.of(context).secondaryText,
                                                                                                                                    fontSize: 17.0,
                                                                                                                                    letterSpacing: 0.4,
                                                                                                                                    fontWeight: FontWeight.normal,
                                                                                                                                  ),
                                                                                                                            ).animateOnPageLoad(animationsMap['textOnPageLoadAnimation2']!),
                                                                                                                          ),
                                                                                                                        ),
                                                                                                                      ],
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                ].divide(SizedBox(height: 2.0)),
                                                                                                              ),
                                                                                                            ).animateOnPageLoad(animationsMap['containerOnPageLoadAnimation1']!),
                                                                                                          ),
                                                                                                        ].divide(SizedBox(width: 12.0)),
                                                                                                      ),
                                                                                                    ),
                                                                                                  ],
                                                                                                ),
                                                                                              ),
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                        Icon(
                                                                                          FFIcons.kclockFilled,
                                                                                          color: FlutterFlowTheme.of(context).accent1,
                                                                                          size: 17.0,
                                                                                        ),
                                                                                      ].divide(SizedBox(width: 16.0)),
                                                                                    ),
                                                                                  ),
                                                                                ].divide(SizedBox(height: 6.0)),
                                                                              ).animateOnPageLoad(animationsMap['columnOnPageLoadAnimation2']!),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      Divider(
                                                                        height:
                                                                            12.0,
                                                                        thickness:
                                                                            1.0,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        height:
                                                                            6.0)),
                                                                  ).animateOnPageLoad(
                                                                      animationsMap[
                                                                          'columnOnPageLoadAnimation1']!),
                                                                );
                                                              },
                                                            ).animateOnPageLoad(
                                                                animationsMap[
                                                                    'listViewOnPageLoadAnimation1']!);
                                                          },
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
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Expanded(
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    8.0,
                                                                    0.0,
                                                                    6.0),
                                                        child: Builder(
                                                          builder: (context) {
                                                            final topClients =
                                                                FFAppState()
                                                                    .farmers
                                                                    .map((e) =>
                                                                        e)
                                                                    .toList();
                                                            if (topClients
                                                                .isEmpty) {
                                                              return NoDataWidget();
                                                            }

                                                            return ListView
                                                                .builder(
                                                              padding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              shrinkWrap: true,
                                                              scrollDirection:
                                                                  Axis.vertical,
                                                              itemCount:
                                                                  topClients
                                                                      .length,
                                                              itemBuilder: (context,
                                                                  topClientsIndex) {
                                                                final topClientsItem =
                                                                    topClients[
                                                                        topClientsIndex];
                                                                return Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          4.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      InkWell(
                                                                        splashColor:
                                                                            Colors.transparent,
                                                                        focusColor:
                                                                            Colors.transparent,
                                                                        hoverColor:
                                                                            Colors.transparent,
                                                                        highlightColor:
                                                                            Colors.transparent,
                                                                        onTap:
                                                                            () async {
                                                                          if (FFAppState()
                                                                              .farmers
                                                                              .containsMap(topClientsItem)) {
                                                                            context.pushNamed(
                                                                              FarmerProfileWidget.routeName,
                                                                              queryParameters: {
                                                                                'farmerInformation': serializeParam(
                                                                                  functions.getFarmerByUuid(
                                                                                      getJsonField(
                                                                                        topClientsItem,
                                                                                        r'''$.uuid''',
                                                                                      ).toString(),
                                                                                      FFAppState().farmers.toList()),
                                                                                  ParamType.JSON,
                                                                                ),
                                                                              }.withoutNulls,
                                                                              extra: <String, dynamic>{
                                                                                '__transition_info__': TransitionInfo(
                                                                                  hasTransition: true,
                                                                                  transitionType: PageTransitionType.rightToLeft,
                                                                                  duration: Duration(milliseconds: 500),
                                                                                ),
                                                                              },
                                                                            );
                                                                          }
                                                                        },
                                                                        child:
                                                                            Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          children: [
                                                                            Expanded(
                                                                              child: Padding(
                                                                                padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                                                                                child: Column(
                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                  children: [
                                                                                    Expanded(
                                                                                      child: Row(
                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                        crossAxisAlignment: CrossAxisAlignment.center,
                                                                                        children: [
                                                                                          Expanded(
                                                                                            flex: 10,
                                                                                            child: Column(
                                                                                              mainAxisSize: MainAxisSize.max,
                                                                                              mainAxisAlignment: MainAxisAlignment.center,
                                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                                              children: [
                                                                                                Expanded(
                                                                                                  child: Row(
                                                                                                    mainAxisSize: MainAxisSize.max,
                                                                                                    children: [
                                                                                                      Expanded(
                                                                                                        flex: 3,
                                                                                                        child: Row(
                                                                                                          mainAxisSize: MainAxisSize.max,
                                                                                                          children: [
                                                                                                            Expanded(
                                                                                                              flex: 6,
                                                                                                              child: Container(
                                                                                                                width: double.infinity,
                                                                                                                height: 42.0,
                                                                                                                decoration: BoxDecoration(
                                                                                                                  color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                                                ),
                                                                                                                child: Column(
                                                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                                  children: [
                                                                                                                    Expanded(
                                                                                                                      child: Row(
                                                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                                                        children: [
                                                                                                                          Align(
                                                                                                                            alignment: AlignmentDirectional(-1.0, 0.0),
                                                                                                                            child: Text(
                                                                                                                              '${valueOrDefault<String>(
                                                                                                                                getJsonField(
                                                                                                                                  topClientsItem,
                                                                                                                                  r'''$.first_name''',
                                                                                                                                )?.toString(),
                                                                                                                                'Mweemba',
                                                                                                                              )} ${valueOrDefault<String>(
                                                                                                                                getJsonField(
                                                                                                                                  topClientsItem,
                                                                                                                                  r'''$.surname''',
                                                                                                                                )?.toString(),
                                                                                                                                'Simuyi',
                                                                                                                              )}',
                                                                                                                              textAlign: TextAlign.start,
                                                                                                                              maxLines: 1,
                                                                                                                              style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                                                    fontFamily: 'Helvetica Display Now',
                                                                                                                                    color: FlutterFlowTheme.of(context).primaryText,
                                                                                                                                    fontSize: 17.0,
                                                                                                                                    letterSpacing: 0.4,
                                                                                                                                    fontWeight: FontWeight.bold,
                                                                                                                                  ),
                                                                                                                            ).animateOnPageLoad(animationsMap['textOnPageLoadAnimation3']!),
                                                                                                                          ),
                                                                                                                        ].divide(SizedBox(width: 4.0)),
                                                                                                                      ),
                                                                                                                    ),
                                                                                                                    Expanded(
                                                                                                                      child: Row(
                                                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                                                        children: [
                                                                                                                          Expanded(
                                                                                                                            child: Align(
                                                                                                                              alignment: AlignmentDirectional(-1.0, 0.0),
                                                                                                                              child: Text(
                                                                                                                                valueOrDefault<String>(
                                                                                                                                  getJsonField(
                                                                                                                                    topClientsItem,
                                                                                                                                    r'''$.nrc''',
                                                                                                                                  )?.toString(),
                                                                                                                                  '360140/10/1',
                                                                                                                                ),
                                                                                                                                textAlign: TextAlign.start,
                                                                                                                                maxLines: 1,
                                                                                                                                style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                                                      fontFamily: 'Helvetica Display Now',
                                                                                                                                      color: FlutterFlowTheme.of(context).secondaryText,
                                                                                                                                      fontSize: 17.0,
                                                                                                                                      letterSpacing: 0.4,
                                                                                                                                      fontWeight: FontWeight.normal,
                                                                                                                                    ),
                                                                                                                              ).animateOnPageLoad(animationsMap['textOnPageLoadAnimation4']!),
                                                                                                                            ),
                                                                                                                          ),
                                                                                                                        ],
                                                                                                                      ),
                                                                                                                    ),
                                                                                                                  ].divide(SizedBox(height: 2.0)),
                                                                                                                ),
                                                                                                              ).animateOnPageLoad(animationsMap['containerOnPageLoadAnimation2']!),
                                                                                                            ),
                                                                                                          ].divide(SizedBox(width: 12.0)),
                                                                                                        ),
                                                                                                      ),
                                                                                                    ],
                                                                                                  ),
                                                                                                ),
                                                                                              ],
                                                                                            ),
                                                                                          ),
                                                                                          Icon(
                                                                                            FFIcons.kcircleCheckFilled,
                                                                                            color: FlutterFlowTheme.of(context).primary,
                                                                                            size: 17.0,
                                                                                          ),
                                                                                        ].divide(SizedBox(width: 16.0)),
                                                                                      ),
                                                                                    ),
                                                                                  ].divide(SizedBox(height: 6.0)),
                                                                                ).animateOnPageLoad(animationsMap['columnOnPageLoadAnimation4']!),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                      Divider(
                                                                        height:
                                                                            12.0,
                                                                        thickness:
                                                                            1.0,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        height:
                                                                            6.0)),
                                                                  ).animateOnPageLoad(
                                                                      animationsMap[
                                                                          'columnOnPageLoadAnimation3']!),
                                                                );
                                                              },
                                                            ).animateOnPageLoad(
                                                                animationsMap[
                                                                    'listViewOnPageLoadAnimation2']!);
                                                          },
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
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Expanded(
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    8.0,
                                                                    0.0,
                                                                    6.0),
                                                        child: Builder(
                                                          builder: (context) {
                                                            final topClients =
                                                                FFAppState()
                                                                    .unsyncedJSON
                                                                    .toList();
                                                            if (topClients
                                                                .isEmpty) {
                                                              return NoDataWidget();
                                                            }

                                                            return ListView
                                                                .builder(
                                                              padding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              shrinkWrap: true,
                                                              scrollDirection:
                                                                  Axis.vertical,
                                                              itemCount:
                                                                  topClients
                                                                      .length,
                                                              itemBuilder: (context,
                                                                  topClientsIndex) {
                                                                final topClientsItem =
                                                                    topClients[
                                                                        topClientsIndex];
                                                                return Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          4.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        children: [
                                                                          Expanded(
                                                                            child:
                                                                                Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                                                                              child: Column(
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                children: [
                                                                                  Expanded(
                                                                                    child: Row(
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                                                      children: [
                                                                                        Expanded(
                                                                                          flex: 10,
                                                                                          child: Column(
                                                                                            mainAxisSize: MainAxisSize.max,
                                                                                            mainAxisAlignment: MainAxisAlignment.center,
                                                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                                                            children: [
                                                                                              Expanded(
                                                                                                child: Row(
                                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                                  children: [
                                                                                                    Expanded(
                                                                                                      flex: 3,
                                                                                                      child: Row(
                                                                                                        mainAxisSize: MainAxisSize.max,
                                                                                                        children: [
                                                                                                          Expanded(
                                                                                                            flex: 6,
                                                                                                            child: Container(
                                                                                                              width: double.infinity,
                                                                                                              height: 42.0,
                                                                                                              decoration: BoxDecoration(
                                                                                                                color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                                              ),
                                                                                                              child: Column(
                                                                                                                mainAxisSize: MainAxisSize.max,
                                                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                                                children: [
                                                                                                                  Expanded(
                                                                                                                    child: Row(
                                                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                                                      children: [
                                                                                                                        Align(
                                                                                                                          alignment: AlignmentDirectional(-1.0, 0.0),
                                                                                                                          child: Text(
                                                                                                                            '${valueOrDefault<String>(
                                                                                                                              getJsonField(
                                                                                                                                topClientsItem,
                                                                                                                                r'''$.first_name''',
                                                                                                                              )?.toString(),
                                                                                                                              'Mweemba',
                                                                                                                            )} ${valueOrDefault<String>(
                                                                                                                              getJsonField(
                                                                                                                                topClientsItem,
                                                                                                                                r'''$.surname''',
                                                                                                                              )?.toString(),
                                                                                                                              'Simuyi',
                                                                                                                            )}',
                                                                                                                            textAlign: TextAlign.start,
                                                                                                                            maxLines: 1,
                                                                                                                            style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                                                  fontFamily: 'Helvetica Display Now',
                                                                                                                                  color: FlutterFlowTheme.of(context).primaryText,
                                                                                                                                  fontSize: 17.0,
                                                                                                                                  letterSpacing: 0.4,
                                                                                                                                  fontWeight: FontWeight.bold,
                                                                                                                                ),
                                                                                                                          ).animateOnPageLoad(animationsMap['textOnPageLoadAnimation5']!),
                                                                                                                        ),
                                                                                                                      ].divide(SizedBox(width: 4.0)),
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                  Expanded(
                                                                                                                    child: Row(
                                                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                                                      children: [
                                                                                                                        Expanded(
                                                                                                                          child: Align(
                                                                                                                            alignment: AlignmentDirectional(-1.0, 0.0),
                                                                                                                            child: Text(
                                                                                                                              valueOrDefault<String>(
                                                                                                                                getJsonField(
                                                                                                                                  topClientsItem,
                                                                                                                                  r'''$.nrc''',
                                                                                                                                )?.toString(),
                                                                                                                                '360140/10/1',
                                                                                                                              ),
                                                                                                                              textAlign: TextAlign.start,
                                                                                                                              maxLines: 1,
                                                                                                                              style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                                                    fontFamily: 'Helvetica Display Now',
                                                                                                                                    color: FlutterFlowTheme.of(context).secondaryText,
                                                                                                                                    fontSize: 17.0,
                                                                                                                                    letterSpacing: 0.4,
                                                                                                                                    fontWeight: FontWeight.normal,
                                                                                                                                  ),
                                                                                                                            ).animateOnPageLoad(animationsMap['textOnPageLoadAnimation6']!),
                                                                                                                          ),
                                                                                                                        ),
                                                                                                                      ],
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                ].divide(SizedBox(height: 2.0)),
                                                                                                              ),
                                                                                                            ).animateOnPageLoad(animationsMap['containerOnPageLoadAnimation3']!),
                                                                                                          ),
                                                                                                        ].divide(SizedBox(width: 12.0)),
                                                                                                      ),
                                                                                                    ),
                                                                                                  ],
                                                                                                ),
                                                                                              ),
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                        Icon(
                                                                                          FFIcons.kcircleXFilled,
                                                                                          color: FlutterFlowTheme.of(context).red1,
                                                                                          size: 17.0,
                                                                                        ),
                                                                                      ].divide(SizedBox(width: 16.0)),
                                                                                    ),
                                                                                  ),
                                                                                ].divide(SizedBox(height: 6.0)),
                                                                              ).animateOnPageLoad(animationsMap['columnOnPageLoadAnimation6']!),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      Divider(
                                                                        height:
                                                                            12.0,
                                                                        thickness:
                                                                            1.0,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .grey2,
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        height:
                                                                            6.0)),
                                                                  ).animateOnPageLoad(
                                                                      animationsMap[
                                                                          'columnOnPageLoadAnimation5']!),
                                                                );
                                                              },
                                                            ).animateOnPageLoad(
                                                                animationsMap[
                                                                    'listViewOnPageLoadAnimation3']!);
                                                          },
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
