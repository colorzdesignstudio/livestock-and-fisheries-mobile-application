import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'choice_chips_model.dart';
export 'choice_chips_model.dart';

class ChoiceChipsWidget extends StatefulWidget {
  const ChoiceChipsWidget({super.key});

  @override
  State<ChoiceChipsWidget> createState() => _ChoiceChipsWidgetState();
}

class _ChoiceChipsWidgetState extends State<ChoiceChipsWidget> {
  late ChoiceChipsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChoiceChipsModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 6.0),
      child: FlutterFlowChoiceChips(
        options: [
          ChipData(FFLocalizations.of(context).getText(
            '3cs5frli' /* Crops */,
          )),
          ChipData(FFLocalizations.of(context).getText(
            '26z6414x' /* Animals */,
          )),
          ChipData(FFLocalizations.of(context).getText(
            'ipm18b5v' /* Feed */,
          )),
          ChipData(FFLocalizations.of(context).getText(
            'gxp9ix6b' /* Fruits */,
          )),
          ChipData(FFLocalizations.of(context).getText(
            'd1fynyjy' /* Fields */,
          ))
        ],
        onChanged: (val) =>
            safeSetState(() => _model.choiceChipsValue = val?.firstOrNull),
        selectedChipStyle: ChipStyle(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'Helvetica Display Now',
                color: FlutterFlowTheme.of(context).info,
                fontSize: 15.0,
                letterSpacing: 0.4,
              ),
          iconColor: FlutterFlowTheme.of(context).info,
          iconSize: 15.0,
          labelPadding: EdgeInsetsDirectional.fromSTEB(7.0, 2.0, 7.0, 2.0),
          elevation: 2.0,
          borderRadius: BorderRadius.circular(80.0),
        ),
        unselectedChipStyle: ChipStyle(
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'Helvetica Display Now',
                color: FlutterFlowTheme.of(context).secondaryText,
                fontSize: 15.0,
                letterSpacing: 0.6,
              ),
          iconColor: FlutterFlowTheme.of(context).secondaryText,
          iconSize: 16.0,
          elevation: 0.0,
          borderRadius: BorderRadius.circular(8.0),
        ),
        chipSpacing: 8.0,
        rowSpacing: 8.0,
        multiselect: false,
        alignment: WrapAlignment.start,
        controller: _model.choiceChipsValueController ??=
            FormFieldController<List<String>>(
          [],
        ),
        wrapped: true,
      ),
    );
  }
}
