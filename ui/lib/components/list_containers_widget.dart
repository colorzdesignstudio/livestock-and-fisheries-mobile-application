import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'list_containers_model.dart';
export 'list_containers_model.dart';

class ListContainersWidget extends StatefulWidget {
  const ListContainersWidget({
    super.key,
    required this.listData,
  });

  final List<dynamic>? listData;

  @override
  State<ListContainersWidget> createState() => _ListContainersWidgetState();
}

class _ListContainersWidgetState extends State<ListContainersWidget> {
  late ListContainersModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListContainersModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        final listData = widget.listData!.toList();

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          controller: _model.rowController,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: List.generate(listData.length, (listDataIndex) {
              final listDataItem = listData[listDataIndex];
              return Material(
                color: Colors.transparent,
                elevation: 1.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(80.0),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    borderRadius: BorderRadius.circular(80.0),
                  ),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(12.0, 8.0, 12.0, 8.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment:
                          (FFMainAxisAlignment.center).flutterValue,
                      children: [
                        Expanded(
                          child: Text(
                            getJsonField(
                              listDataItem,
                              r'''$.name''',
                            ).toString(),
                            style: FlutterFlowTheme.of(context)
                                .labelLarge
                                .override(
                                  fontFamily: 'Helvetica Display Now',
                                  fontSize: 15.0,
                                  letterSpacing: 0.0,
                                ),
                          ),
                        ),
                        Icon(
                          Icons.cancel,
                          color: FlutterFlowTheme.of(context).red1,
                          size: 12.0,
                        ),
                      ].divide(SizedBox(width: 6.0)),
                    ),
                  ),
                ),
              );
            }).divide(SizedBox(width: 8.0)),
          ),
        );
      },
    );
  }
}
