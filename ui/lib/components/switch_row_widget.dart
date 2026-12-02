import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'switch_row_model.dart';
export 'switch_row_model.dart';

class SwitchRowWidget extends StatefulWidget {
  const SwitchRowWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.onToggle,
    required this.initial,
  });

  final Widget? icon;
  final String? title;
  final Future Function(bool switchOn)? onToggle;
  final bool? initial;

  @override
  State<SwitchRowWidget> createState() => _SwitchRowWidgetState();
}

class _SwitchRowWidgetState extends State<SwitchRowWidget> {
  late SwitchRowModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SwitchRowModel());

    _model.switchValue = widget.initial!;
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await widget.onToggle?.call();
      },
      child: Container(
        height: 60.0,
        decoration: BoxDecoration(),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
            crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Material(
                color: Colors.transparent,
                elevation: 2.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(99.0),
                ),
                child: Container(
                  width: 32.0,
                  height: 32.0,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        FlutterFlowTheme.of(context).secondary,
                        FlutterFlowTheme.of(context).primary
                      ],
                      stops: [0.0, 1.0],
                      begin: AlignmentDirectional(0.0, -1.0),
                      end: AlignmentDirectional(0, 1.0),
                    ),
                    borderRadius: BorderRadius.circular(99.0),
                  ),
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: widget.icon!,
                ),
              ),
              Expanded(
                flex: 1,
                child: Text(
                  valueOrDefault<String>(
                    widget.title,
                    'Settings',
                  ),
                  maxLines: 1,
                  style: FlutterFlowTheme.of(context).titleSmall.override(
                        fontFamily: 'Helvetica Display Now',
                        color: FlutterFlowTheme.of(context).primaryText,
                        fontSize: 16.5,
                        letterSpacing: 0.4,
                        fontWeight: FontWeight.w500,
                        lineHeight: 1.32,
                      ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Switch.adaptive(
                value: _model.switchValue!,
                onChanged: (newValue) async {
                  safeSetState(() => _model.switchValue = newValue);
                  if (newValue) {
                    await widget.onToggle?.call(
                      true,
                    );
                  } else {
                    await widget.onToggle?.call(
                      false,
                    );
                  }
                },
                activeColor: FlutterFlowTheme.of(context).primaryBackground,
                activeTrackColor: FlutterFlowTheme.of(context).primary,
                inactiveTrackColor: FlutterFlowTheme.of(context).grey2,
                inactiveThumbColor:
                    FlutterFlowTheme.of(context).primaryBackground,
              ),
            ].divide(SizedBox(width: 18.0)),
          ),
        ),
      ),
    );
  }
}
