import '/components/no_data_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'recent_geo_reports_model.dart';
export 'recent_geo_reports_model.dart';

/// DSL component recentGeoReports
class RecentGeoReportsWidget extends StatefulWidget {
  const RecentGeoReportsWidget({
    super.key,
    this.updates,
  });

  final List<dynamic>? updates;

  @override
  State<RecentGeoReportsWidget> createState() => _RecentGeoReportsWidgetState();
}

class _RecentGeoReportsWidgetState extends State<RecentGeoReportsWidget> {
  late RecentGeoReportsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RecentGeoReportsModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).grey2,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
          crossAxisAlignment: (FFCrossAxisAlignment.start).flutterValue,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment:
                  (FFMainAxisAlignment.spaceBetween).flutterValue,
              crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Expanded(
                  child: Text(
                    FFLocalizations.of(context).getText(
                      'bera14m3' /* Recent Geo Updates */,
                    ),
                    style: FlutterFlowTheme.of(context).titleMedium.override(
                          fontFamily: 'Helvetica Display Now',
                          color: FlutterFlowTheme.of(context).primaryText,
                          letterSpacing: 0.4,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                Icon(
                  Icons.map,
                  color: FlutterFlowTheme.of(context).primary,
                  size: 20.0,
                ),
              ],
            ),
            Text(
              FFLocalizations.of(context).getText(
                '5dvp6cld' /* Latest geographic data from yo... */,
              ),
              style: FlutterFlowTheme.of(context).labelSmall.override(
                    fontFamily: 'Helvetica Display Now',
                    color: FlutterFlowTheme.of(context).secondaryText,
                    fontSize: 13.0,
                    letterSpacing: 0.4,
                  ),
            ),
            Expanded(
              child: Builder(
                builder: (context) {
                  final update = widget.updates?.toList() ?? [];
                  if (update.isEmpty) {
                    return NoDataWidget();
                  }

                  return ListView.builder(
                    padding: EdgeInsets.zero,
                    primary: false,
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: update.length,
                    itemBuilder: (context, updateIndex) {
                      final updateItem = update[updateIndex];
                      return Container(
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 8.0, 0.0, 8.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment:
                                (FFMainAxisAlignment.start).flutterValue,
                            crossAxisAlignment:
                                (FFCrossAxisAlignment.center).flutterValue,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Icon(
                                Icons.place,
                                color: FlutterFlowTheme.of(context).primary,
                                size: 18.0,
                              ),
                              Expanded(
                                child: Text(
                                  valueOrDefault<String>(
                                    getJsonField(
                                      updateItem,
                                      r'''$.name''',
                                    )?.toString(),
                                    'Geo update',
                                  ),
                                  maxLines: 1,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'Helvetica Display Now',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ),
                              Text(
                                getJsonField(
                                  updateItem,
                                  r'''$.updated_at''',
                                ).toString(),
                                maxLines: 1,
                                style: FlutterFlowTheme.of(context)
                                    .labelSmall
                                    .override(
                                      fontFamily: 'Helvetica Display Now',
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      letterSpacing: 0.0,
                                    ),
                              ),
                            ].divide(SizedBox(width: 8.0)),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ].divide(SizedBox(height: 8.0)),
        ),
      ),
    );
  }
}
